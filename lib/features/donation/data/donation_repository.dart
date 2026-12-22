import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import 'package:alp_mobile_app/core/config/app_config.dart';
import 'package:alp_mobile_app/core/services/api_client.dart';
import '../models/donation_draft.dart';
import '../models/donor_info.dart';
import '../models/submit_result.dart';

class DonationRepository {
  DonationRepository(this._api);

  final ApiClient _api;

  /// #4 POST /donations/drafts
  Future<DonationDraft> createDraft(List<DraftItemRequest> items) async {
    // Buang item quantity 0 agar tidak memicu HTTP 400.
    final filtered = items.where((e) => e.quantity > 0).toList();
    if (filtered.isEmpty) {
      throw ArgumentError('Pilih minimal satu barang dengan jumlah lebih dari 0.');
    }

    final json = AppConfig.useMockApi
        ? await _loadMock('assets/mock/draft.json')
        : await _api.post(
      '/donations/drafts',
      data: {'items': filtered.map((e) => e.toJson()).toList()},
    );
    return DonationDraft.fromJson(json);
  }

  /// #5 POST /donations/{donation_id}/photo (multipart/form-data)
  Future<Map<String, dynamic>> uploadPhoto(
      int donationId,
      File file, {
        String? description,
      }) async {
    if (AppConfig.useMockApi) {
      return _loadMock('assets/mock/photo.json');
    }

    final form = FormData.fromMap({
      'photo': await MultipartFile.fromFile(
        file.path,
        filename: file.uri.pathSegments.last,
      ),
      if (description != null && description.isNotEmpty) 'description': description,
    });
    return _api.postMultipart('/donations/$donationId/photo', form);
  }

  /// #6 PATCH /donations/{donation_id}/donor-info
  Future<DonorInfo> updateDonorInfo(int donationId, DonorInfoRequest request) async {
    final json = AppConfig.useMockApi
        ? await _loadMock('assets/mock/donor_info.json')
        : await _api.patch(
      '/donations/$donationId/donor-info',
      data: request.toJson(),
    );
    return DonorInfo.fromJson(json);
  }

  /// #7 POST /donations/{donation_id}/submit
  Future<SubmitResult> submit(int donationId) async {
    final json = AppConfig.useMockApi
        ? await _loadMock('assets/mock/submit.json')
        : await _api.post(
      '/donations/$donationId/submit',
      data: {'confirmation': true},
    );
    return SubmitResult.fromJson(json);
  }

  Future<Map<String, dynamic>> _loadMock(String path) async {
    final raw = await rootBundle.loadString(path);
    return jsonDecode(raw) as Map<String, dynamic>;
  }
}