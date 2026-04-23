class Routes {
  Routes._();

  static const signin = '/signin';
  static const signup = '/signup';
  static const dashboard = '/';
  static const profile = '/profile';
  static const palpite = '/palpite';
  static const resultado = '/resultado';
  static const campeonato = '/campeonato';
  static const apostas = '/apostas/:round/:matchId';

  static String apostasForMatch(int round, int matchId) =>
      '/apostas/$round/$matchId';
}
