import 'lib/components/header_component.dart';
import 'lib/components/hero_component.dart';
import 'lib/components/tabs_component.dart';
import 'lib/components/footer_component.dart';

/// Punto de entrada. Cada componente crea y monta su propio DOM.
void main() {
  HeaderComponent.render(); // <header> + toggle de tema
  HeroComponent.render(); // <section class="hero">
  TabsComponent.render(); // <nav> + <main> + contenido inicial
  FooterComponent.render(); // <footer> con año en curso
}
