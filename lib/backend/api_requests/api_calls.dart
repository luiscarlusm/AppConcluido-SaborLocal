import 'dart:convert';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Color, DateTimeRange;
// Redundant when the data-type schema export already re-exports it.
// ignore: unnecessary_import
import 'package:from_css_color/from_css_color.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class CepCall {
  static Future<ApiCallResponse> call({
    String? cep = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'CEP',
      apiUrl: 'viacep.com.br/ws/${cep}/json/',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? rua(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.logradouro''',
      ));
  static String? bairro(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.bairro''',
      ));
  static String? cidade(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.localidade''',
      ));
  static String? estado(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.uf''',
      ));
}

class CadastroCall {
  static Future<ApiCallResponse> call({
    String? name = '',
    String? email = '',
    String? password = '',
    String? cpf = '',
  }) async {
    final ffApiRequestBody = '''
{
"name": ${name == null ? 'null' : '"${escapeStringForJson(name)}"'},
"email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'},
"password": ${password == null ? 'null' : '"${escapeStringForJson(password)}"'},
"cpf": ${cpf == null ? 'null' : '"${escapeStringForJson(cpf)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'cadastro',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:AudoSZ5I/auth/signup',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? authToken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.authToken''',
      ));
  static int? user(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user_id''',
      ));
}

class LoginCall {
  static Future<ApiCallResponse> call({
    String? email = '',
    String? password = '',
  }) async {
    final ffApiRequestBody = '''
{
"email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'},
"password": ${password == null ? 'null' : '"${escapeStringForJson(password)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Login',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:AudoSZ5I/auth/login',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? authToken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.authToken''',
      ));
  static int? user(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user_id''',
      ));
}

class ClienteCall {
  static Future<ApiCallResponse> call({
    String? celular = '',
    String? cpf = '',
    String? token = '',
  }) async {
    final ffApiRequestBody = '''
{
"celular": ${celular == null ? 'null' : '"${escapeStringForJson(celular)}"'},
"cpf": ${cpf == null ? 'null' : '"${escapeStringForJson(cpf)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'cliente',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:VM1MdIex/cliente',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SendgridCall {
  static Future<ApiCallResponse> call({
    String? email = '',
  }) async {
    final ffApiRequestBody = '''
{"email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Sendgrid',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:AudoSZ5I/message/send_welcome_email',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ValidaOTPCall {
  static Future<ApiCallResponse> call({
    String? codigoOpt = '',
    String? email = '',
  }) async {
    final ffApiRequestBody = '''
{
  "codigo": ${codigoOpt == null ? 'null' : '"${escapeStringForJson(codigoOpt)}"'},
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Valida OTP',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:AudoSZ5I/auth/verify_otp',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PerfilCall {
  static Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'perfil',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:AudoSZ5I/perfil',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? name(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.name''',
      ));
  static String? email(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.email''',
      ));
  static String? cpf(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cpf''',
      ));
  static String? telefone(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.telefone''',
      ));
  static String? foto(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.foto_url''',
      ));
}

class AtualizarFotoCall {
  static Future<ApiCallResponse> call({
    FFUploadedFile? foto,
    String? token = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'atualizarFoto',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:AudoSZ5I/user/foto',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${token}',
      },
      params: {
        'foto': foto,
      },
      bodyType: BodyType.MULTIPART,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AtualizarPerfilCall {
  static Future<ApiCallResponse> call({
    String? token = '',
    String? name = '',
    String? telefone = '',
  }) async {
    final ffApiRequestBody = '''
{
  "name": ${name == null ? 'null' : '"${escapeStringForJson(name)}"'},
  "celular": ${telefone == null ? 'null' : '"${escapeStringForJson(telefone)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'atualizarPerfil',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:AudoSZ5I/perfil/editar',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PagarCartaoCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
    int? parcelas = 1,
    String? nomeTitular = '',
    String? numeroCartao = '',
    String? validadeMes = '',
    String? validadeAno = '',
    String? ccv = '',
    bool? salvarCartao,
    bool? usarCartaoSalvo,
    double? valor,
  }) async {
    final ffApiRequestBody = '''
{
  "valor": ${valor},
  "parcelas": ${parcelas},
  "nome_titular": ${nomeTitular == null ? 'null' : '"${escapeStringForJson(nomeTitular)}"'},
  "numero_cartao": ${numeroCartao == null ? 'null' : '"${escapeStringForJson(numeroCartao)}"'},
  "validade_mes": ${validadeMes == null ? 'null' : '"${escapeStringForJson(validadeMes)}"'},
  "validade_ano": ${validadeAno == null ? 'null' : '"${escapeStringForJson(validadeAno)}"'},
  "ccv": ${ccv == null ? 'null' : '"${escapeStringForJson(ccv)}"'},
  "salvar_cartao": ${salvarCartao},
  "usar_cartao_salvo": ${usarCartaoSalvo}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'pagarCartao',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:SYYH5eRT/asaas_pagar_cartao',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class EnderecoCall {
  static Future<ApiCallResponse> call({
    String? logradouro = '',
    String? numero = '',
    String? complemento = '',
    String? referencia = '',
    String? authToken = '',
    String? cep = '',
  }) async {
    final ffApiRequestBody = '''
{
  "logradouro": ${logradouro == null ? 'null' : '"${escapeStringForJson(logradouro)}"'},
  "numero": ${numero == null ? 'null' : '"${escapeStringForJson(numero)}"'},
  "complemento": ${complemento == null ? 'null' : '"${escapeStringForJson(complemento)}"'},
  "referencia": ${referencia == null ? 'null' : '"${escapeStringForJson(referencia)}"'},
  "authToken": ${authToken == null ? 'null' : '"${escapeStringForJson(authToken)}"'},
  "cep": ${cep == null ? 'null' : '"${escapeStringForJson(cep)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Endereco',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:VM1MdIex/endereco',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
        'Content-type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PedidosHojeCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'pedidosHoje',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:Henk71xG/pedidos_hoje',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<int>? ids(dynamic response) => (getJsonField(
        response,
        r'''$[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<int>? totais(dynamic response) => (getJsonField(
        response,
        r'''$[:].total''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<int>? status(dynamic response) => (getJsonField(
        response,
        r'''$[:].status_pedido_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static dynamic lista(dynamic response) => getJsonField(
        response,
        r'''$[:]''',
      );
}

class EuCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'eu',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:Henk71xG/eu',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class MudarStatusCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
    int? pedidoId,
    int? statusId,
  }) async {
    final ffApiRequestBody = '''
{
  "pedido_id": ${pedidoId},
  "status_pedido_id": ${statusId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'mudarStatus',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:Henk71xG/mudar_status',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class EditarProdutoCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
    int? produtoId,
    String? nome = '',
    String? descricao = '',
    double? preco,
    int? qtdDisp,
    String? categoria = '',
    bool? destaque,
    String? urlImagem = '',
  }) async {
    final ffApiRequestBody = '''
{
  "produto_id": ${produtoId},
  "nome": ${nome == null ? 'null' : '"${escapeStringForJson(nome)}"'},
  "descricao": ${descricao == null ? 'null' : '"${escapeStringForJson(descricao)}"'},
  "preco": ${preco},
  "qtd_disp": ${qtdDisp},
  "categoria": ${categoria == null ? 'null' : '"${escapeStringForJson(categoria)}"'},
  "destaque": ${destaque},
  "url_imagem": ${urlImagem == null ? 'null' : '"${escapeStringForJson(urlImagem)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'editarProduto',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:Henk71xG/editar_produto',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ProdutoCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'produto',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:VM1MdIex/produto',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<bool>? destaque(dynamic response) => (getJsonField(
        response,
        r'''$[:].destaque''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<bool>(x))
          .withoutNulls
          .toList();
  static List<String>? imagem(dynamic response) => (getJsonField(
        response,
        r'''$[:].url_imagem''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? categoria(dynamic response) => (getJsonField(
        response,
        r'''$[:].categoria''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<int>? preco(dynamic response) => (getJsonField(
        response,
        r'''$[:].preco''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<String>? descricao(dynamic response) => (getJsonField(
        response,
        r'''$[:].descricao''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? nome(dynamic response) => (getJsonField(
        response,
        r'''$[:].nome''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static dynamic lista(dynamic response) => getJsonField(
        response,
        r'''$[:]''',
      );
}

class PapeisCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'papeis',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:Henk71xG/papeis',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SalvarPapelCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? papel = '',
  }) async {
    final ffApiRequestBody = '''
{
  "id": ${id},
  "papel": ${papel == null ? 'null' : '"${escapeStringForJson(papel)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'salvarPapel',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:Henk71xG/salvar_papel',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ExcluirPapelCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
  }) async {
    final ffApiRequestBody = '''
{
  "id": ${id}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'excluirPapel',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:Henk71xG/excluir_papel',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AdicionarColaboradorCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
    String? name = '',
    String? email = '',
    String? password = '',
    int? papelId,
  }) async {
    final ffApiRequestBody = '''
{"name": ${name == null ? 'null' : '"${escapeStringForJson(name)}"'}, "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'}, "password": ${password == null ? 'null' : '"${escapeStringForJson(password)}"'}, "papel_id": ${papelId}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'adicionarColaborador',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:Henk71xG/adicionar_colaborador',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ColaboradoresCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'colaboradores',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:Henk71xG/colaboradores',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? lista(dynamic response) => getJsonField(
        response,
        r'''$''',
        true,
      ) as List?;
}

class EditarColaboradorCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
    String? name = '',
    String? email = '',
    int? papelId,
  }) async {
    final ffApiRequestBody = '''
{"id": ${id}, "name": ${name == null ? 'null' : '"${escapeStringForJson(name)}"'}, "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'}, "papel_id": ${papelId}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'editarColaborador',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:Henk71xG/editar_colaborador',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ExcluirColaboradorCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
  }) async {
    final ffApiRequestBody = '''
{"id": ${id}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'excluirColaborador',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:Henk71xG/excluir_colaborador',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AsaasClienteCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'asaasCliente',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:SYYH5eRT/asaas_cliente',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      bodyType: BodyType.NONE,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetEnderecoCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'GetEndereco',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:2PHoUJhe/fixarEndereco',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? logradouro(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.logradouro''',
      ));
  static String? numero(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.numero''',
      ));
  static String? complemento(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.complemento''',
      ));
  static String? cep(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$._cep_info.cep''',
      ));
}

class ListarEnderecosCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'ListarEnderecos',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:2PHoUJhe/listarEnderecos',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class EnviarCodigoResetCall {
  static Future<ApiCallResponse> call({
    String? email = '',
  }) async {
    final ffApiRequestBody = '''
{"email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'EnviarCodigoReset',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:AudoSZ5I/reset/send_otp',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RedefinirSenhaCall {
  static Future<ApiCallResponse> call({
    String? email = '',
    String? codigo = '',
    String? password = '',
    String? confirmPassword = '',
  }) async {
    final ffApiRequestBody = '''
{"email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'}, "codigo": ${codigo == null ? 'null' : '"${escapeStringForJson(codigo)}"'}, "password": ${password == null ? 'null' : '"${escapeStringForJson(password)}"'}, "confirm_password": ${confirmPassword == null ? 'null' : '"${escapeStringForJson(confirmPassword)}"'}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'RedefinirSenha',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:AudoSZ5I/reset/confirm_password',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class HistoricoCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'historico',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:VM1MdIex/historico',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PapeisequipeCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'papeisequipe',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:Henk71xG/papeis_equipe',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DateTime) {
    return item.toIso8601String();
  }
  if (item is Color) {
    return item.toCssString();
  }
  if (item is LatLng) {
    return item.serialize();
  }
  if (item is DateTimeRange) {
    String millis(DateTime d) =>
        '${d.isUtc ? 'u' : 'l'}${d.millisecondsSinceEpoch}';
    return '${millis(item.start)}|${millis(item.end)}';
  }
  if (item is FFPlace) {
    return jsonEncode({
      'latLng': item.latLng.serialize(),
      'name': item.name,
      'address': item.address,
      'city': item.city,
      'state': item.state,
      'country': item.country,
      'zipCode': item.zipCode,
    });
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  final encoded = jsonEncode(input);
  return encoded.substring(1, encoded.length - 1);
}
