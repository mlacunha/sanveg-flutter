class GeoUtils {
  /// Converte Graus, Minutos, Segundos e Direção para Graus Decimais (Alta Precisão).
  /// Regra de Sinal: Se a direção for Sul (S) ou Oeste (W), o valor decimal resultante deve ser negativo.
  /// GD = (Grau + Minuto/60 + Segundo/3600) * (-1 se S ou W)
  static double dmsToDecimal(int degrees, int minutes, double seconds, String direction) {
    double decimal = degrees + (minutes / 60.0) + (seconds / 3600.0);
    
    final dir = direction.trim().toUpperCase();
    if (dir == 'S' || dir == 'W' || dir == 'O') { // 'O' para Oeste em PT-BR
      decimal = decimal * -1;
    }
    
    return decimal;
  }
}
