import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/backend/schema/structs/index.dart';

import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  bool showSplashImage = true;

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => Pag01SplashArtWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => Pag01SplashArtWidget(),
        ),
        FFRoute(
          name: Pag01SplashArtWidget.routeName,
          path: Pag01SplashArtWidget.routePath,
          builder: (context, params) => Pag01SplashArtWidget(),
        ),
        FFRoute(
          name: Pag12AdicionarPagamentosWidget.routeName,
          path: Pag12AdicionarPagamentosWidget.routePath,
          builder: (context, params) => Pag12AdicionarPagamentosWidget(),
        ),
        FFRoute(
          name: Pag13PedidosWidget.routeName,
          path: Pag13PedidosWidget.routePath,
          builder: (context, params) => Pag13PedidosWidget(),
        ),
        FFRoute(
          name: Pag13DashboardWidget.routeName,
          path: Pag13DashboardWidget.routePath,
          builder: (context, params) => Pag13DashboardWidget(),
        ),
        FFRoute(
          name: Pag13LoginDashboardWidget.routeName,
          path: Pag13LoginDashboardWidget.routePath,
          builder: (context, params) => Pag13LoginDashboardWidget(),
        ),
        FFRoute(
          name: Pag13ProdutosWidget.routeName,
          path: Pag13ProdutosWidget.routePath,
          builder: (context, params) => Pag13ProdutosWidget(),
        ),
        FFRoute(
          name: Pag13PapeisWidget.routeName,
          path: Pag13PapeisWidget.routePath,
          builder: (context, params) => Pag13PapeisWidget(),
        ),
        FFRoute(
          name: Pag13ColaboradoresWidget.routeName,
          path: Pag13ColaboradoresWidget.routePath,
          builder: (context, params) => Pag13ColaboradoresWidget(),
        ),
        FFRoute(
          name: Pag04VerificarWidget.routeName,
          path: Pag04VerificarWidget.routePath,
          builder: (context, params) => Pag04VerificarWidget(
            email: params.getParam(
              'email',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: Pag10EditarDadosWidget.routeName,
          path: Pag10EditarDadosWidget.routePath,
          builder: (context, params) => Pag10EditarDadosWidget(
            perfil: params.getParam(
              'perfil',
              ParamType.JSON,
            ),
          ),
        ),
        FFRoute(
          name: Pag09PerfilWidget.routeName,
          path: Pag09PerfilWidget.routePath,
          builder: (context, params) => Pag09PerfilWidget(),
        ),
        FFRoute(
          name: Pag17PedidoConfirmadoWidget.routeName,
          path: Pag17PedidoConfirmadoWidget.routePath,
          builder: (context, params) => Pag17PedidoConfirmadoWidget(
            valor: params.getParam(
              'valor',
              ParamType.double,
            ),
            formaPagamento: params.getParam(
              'formaPagamento',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: Pag03CadastroCPFWidget.routeName,
          path: Pag03CadastroCPFWidget.routePath,
          builder: (context, params) => Pag03CadastroCPFWidget(
            email: params.getParam(
              'email',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: Pag02HomepageWidget.routeName,
          path: Pag02HomepageWidget.routePath,
          builder: (context, params) => Pag02HomepageWidget(),
        ),
        FFRoute(
          name: Pag14CarrinhoWidget.routeName,
          path: Pag14CarrinhoWidget.routePath,
          builder: (context, params) => Pag14CarrinhoWidget(
            entrega: params.getParam(
              'entrega',
              ParamType.double,
            ),
            taxas: params.getParam(
              'taxas',
              ParamType.double,
            ),
            totaldeitens: params.getParam<double>(
              'totaldeitens',
              ParamType.double,
              isList: true,
            ),
          ),
        ),
        FFRoute(
          name: Pag11PagamentosWidget.routeName,
          path: Pag11PagamentosWidget.routePath,
          builder: (context, params) => Pag11PagamentosWidget(),
        ),
        FFRoute(
          name: Pag16PagamentoCartaoWidget.routeName,
          path: Pag16PagamentoCartaoWidget.routePath,
          builder: (context, params) => Pag16PagamentoCartaoWidget(
            valor: params.getParam(
              'valor',
              ParamType.double,
            ),
          ),
        ),
        FFRoute(
          name: Pag18HistoricoWidget.routeName,
          path: Pag18HistoricoWidget.routePath,
          builder: (context, params) => Pag18HistoricoWidget(),
        ),
        FFRoute(
          name: Pag20RedefinirSenhaWidget.routeName,
          path: Pag20RedefinirSenhaWidget.routePath,
          builder: (context, params) => Pag20RedefinirSenhaWidget(
            email: params.getParam(
              'email',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: Pag19EsqueciSenhaWidget.routeName,
          path: Pag19EsqueciSenhaWidget.routePath,
          builder: (context, params) => Pag19EsqueciSenhaWidget(),
        ),
        FFRoute(
          name: Pag08NovoCadastroWidget.routeName,
          path: Pag08NovoCadastroWidget.routePath,
          builder: (context, params) => Pag08NovoCadastroWidget(),
        ),
        FFRoute(
          name: Pag06MenuWidget.routeName,
          path: Pag06MenuWidget.routePath,
          builder: (context, params) => Pag06MenuWidget(),
        ),
        FFRoute(
          name: Pag15ContinuarPagamentoWidget.routeName,
          path: Pag15ContinuarPagamentoWidget.routePath,
          builder: (context, params) => Pag15ContinuarPagamentoWidget(),
        ),
        FFRoute(
          name: Pag05CadastroCEPWidget.routeName,
          path: Pag05CadastroCEPWidget.routePath,
          builder: (context, params) => Pag05CadastroCEPWidget(),
        ),
        FFRoute(
          name: Pag21EnderecosWidget.routeName,
          path: Pag21EnderecosWidget.routePath,
          builder: (context, params) => Pag21EnderecosWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
      observers: ffNavigatorObservers,
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    curve: transitionInfo.transitionType ==
                            PageTransitionType.scale
                        ? const Interval(0.0, 0.5)
                        : Curves.linear,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
