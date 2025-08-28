
enum HomeEmpresaEstado { pendiente, manual, auto, aprobado, pagar, otro }

HomeEmpresaEstado parseEstado(dynamic valor) {
  final s = (valor as String?)?.toLowerCase().trim();
  switch (s) {
    case 'pendiente': return HomeEmpresaEstado.pendiente;
    case 'manual':    return HomeEmpresaEstado.manual;
    case 'auto':      return HomeEmpresaEstado.auto;
    case 'aprobado':  return HomeEmpresaEstado.aprobado;
    case 'pagar':  return HomeEmpresaEstado.pagar;
    default:          return HomeEmpresaEstado.otro;
  }
}
