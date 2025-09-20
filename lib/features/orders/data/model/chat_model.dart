// AI Chat Models
import 'package:fpdart/fpdart.dart';
import 'package:smart_ecommerce/features/orders/data/model/product_model.dart';

import '../../../../api_integration/dio_client.dart';
import '../../../../services/service_locator.dart';

class AIChatResponse {
  final String agentUsed;
  final String aiResponse;
  final List<ProductEntity> products;
  final bool usedFallback;
  final DebugInfo debug;
  final RequestMetadata requestMetadata;

  AIChatResponse({
    required this.agentUsed,
    required this.aiResponse,
    required this.products,
    required this.usedFallback,
    required this.debug,
    required this.requestMetadata,
  });

  factory AIChatResponse.fromJson(Map<String, dynamic> json) {
    return AIChatResponse(
      agentUsed: json['agent_used'] ?? '',
      aiResponse: json['ai_response'] ?? '',
      products: (json['products'] as List<dynamic>?)
          ?.map((e) => ProductEntity.fromJson(e as Map<String, dynamic>))
          .toList() ?? [],
      usedFallback: json['used_fallback'] ?? false,
      debug: DebugInfo.fromJson(json['debug'] ?? {}),
      requestMetadata: RequestMetadata.fromJson(json['request_metadata'] ?? {}),
    );
  }
}

class DebugInfo {
  final double maxDistance;
  final String originalQuery;
  final int productsFound;
  final bool vectorSearchWorked;

  DebugInfo({
    required this.maxDistance,
    required this.originalQuery,
    required this.productsFound,
    required this.vectorSearchWorked,
  });

  factory DebugInfo.fromJson(Map<String, dynamic> json) {
    return DebugInfo(
      maxDistance: (json['max_distance'] ?? 0.0).toDouble(),
      originalQuery: json['original_query'] ?? '',
      productsFound: json['products_found'] ?? 0,
      vectorSearchWorked: json['vector_search_worked'] ?? false,
    );
  }
}

class RequestMetadata {
  final String originalQuery;
  final String agentUsed;
  final int pageRequested;
  final int limitRequested;
  final String timestamp;

  RequestMetadata({
    required this.originalQuery,
    required this.agentUsed,
    required this.pageRequested,
    required this.limitRequested,
    required this.timestamp,
  });

  factory RequestMetadata.fromJson(Map<String, dynamic> json) {
    return RequestMetadata(
      originalQuery: json['original_query'] ?? '',
      agentUsed: json['agent_used'] ?? '',
      pageRequested: json['page_requested'] ?? 1,
      limitRequested: json['limit_requested'] ?? 10,
      timestamp: json['timestamp'] ?? '',
    );
  }
}

class ChatMessage {
  final String id;
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final List<ProductEntity>? products;
  final MessageStatus status;

  ChatMessage({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.products,
    this.status = MessageStatus.sent,
  });

  ChatMessage copyWith({
    String? id,
    String? text,
    bool? isUser,
    DateTime? timestamp,
    List<ProductEntity>? products,
    MessageStatus? status,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      text: text ?? this.text,
      isUser: isUser ?? this.isUser,
      timestamp: timestamp ?? this.timestamp,
      products: products ?? this.products,
      status: status ?? this.status,
    );
  }
}

enum MessageStatus { sending, sent, error }

// AI Chat Repository
abstract class AIChatRepo {
  Future<Either<String, AIChatResponse>> searchWithAI({
    required String query,
    String agent = 'gemini',
  });
}

class AIChatRepoImpl extends AIChatRepo {
  final DioClient _dio = serviceLocator<DioClient>();

  @override
  Future<Either<String, AIChatResponse>> searchWithAI({
    required String query,
    String agent = 'gemini',
  }) async {
    try {
      final result = await _dio.post(
        '/api/products/ai-search', // Add this to your APIEndPoints
        body: {
          'query': query,
          'agent': agent,
        },
      );

      return result.fold((l) {
        return Left(l);
      }, (data) {
        try {
          AIChatResponse response = AIChatResponse.fromJson(data);
          return Right(response);
        } catch (e) {
          return Left('Failed to parse AI response: ${e.toString()}');
        }
      });
    } catch (e) {
      return Left('Network error: ${e.toString()}');
    }
  }
}