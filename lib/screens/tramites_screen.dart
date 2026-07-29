import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/common.dart';
import '../modals/contacto_modal.dart';
import '../modals/formulario_modal.dart';

class TramitesScreen extends StatefulWidget {
  final void Function(int index) onNavigateTab;
  const TramitesScreen({super.key, required this.onNavigateTab});

  @override
  State<TramitesScreen> createState() => _TramitesScreenState();
}

class _TramitesScreenState extends State<TramitesScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(mainAxisSize: MainAxisSize.min, children: const [Text('Trámites y orientación'), HuBadge('HU-002')]),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
            child: SegmentedControl(
              options: const ['Orientación', 'Trámites'],
              selectedIndex: _tab,
              onChanged: (i) => setState(() => _tab = i),
            ),
          ),
          Expanded(child: _tab == 0 ? const _Orientacion() : _Tramites(onNavigateTab: widget.onNavigateTab)),
        ],
      ),
    );
  }
}

class _Orientacion extends StatelessWidget {
  const _Orientacion();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        Row(children: const [SectionTitle('Bloque orientación'), Spacer(), HuBadge('Param. HU-006')]),
        _AccordionCard(
          title: '¿Cómo afiliarme al régimen contributivo?',
          subtitle: 'Guía, requisitos y enlace a EPS autorizadas.',
          body:
              'Pasos: 1) verifica tu capacidad de pago, 2) elige una EPS autorizada, 3) diligencia el '
              'formulario de afiliación, 4) confirma tu inscripción dentro de los 5 días hábiles.',
          chips: const ['Guía PDF', 'EPS autorizadas'],
        ),
        _AccordionCard(
          title: 'Sistema de Afiliación Transaccional (SAT)',
          subtitle: 'Paso a paso para autogestión en línea.',
          body:
              'El SAT te permite afiliarte, trasladarte de EPS o mover tu régimen desde la plataforma '
              'nacional ADRES, sin necesidad de ir a un punto físico.',
          chips: const ['Ir al SAT (ADRES)'],
        ),
        _AccordionCard(
          title: '¿Qué documentos necesito para el traslado de EPS?',
          subtitle: 'Requisitos según tipo de afiliado.',
          body:
              'Cotizante: cédula, formulario de traslado y certificado de permanencia mínima. '
              'Beneficiario: además, documento que acredite el parentesco con el cotizante.',
          chips: const ['Guía PDF'],
        ),
        _AccordionCard(
          title: '¿Cómo consulto mi estado de afiliación en línea?',
          subtitle: 'Desde la APP o el portal ADRES.',
          body:
              'En la sección "Mi aseguramiento" ves tu estado en tiempo real. También puedes consultar '
              'por documento en el portal público de ADRES, sin necesidad de iniciar sesión.',
          chips: const ['Consultar en ADRES'],
        ),
        _AccordionCard(
          title: '¿Qué hago si mi grupo familiar no aparece registrado?',
          subtitle: 'Novedades de núcleo familiar.',
          body:
              'Radica una novedad de inclusión de beneficiario adjuntando el registro civil o documento '
              'de parentesco. La EPS tiene 15 días hábiles para resolverla.',
          chips: const ['Guía PDF'],
        ),
      ],
    );
  }
}

class _AccordionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String body;
  final List<String> chips;
  const _AccordionCard({required this.title, required this.subtitle, required this.body, required this.chips});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: InfoCard(
          padding: EdgeInsets.zero,
          child: ExpansionTile(
            tilePadding: const EdgeInsets.fromLTRB(14, 4, 14, 4),
            childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            title: Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: p.ink900)),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(subtitle, style: TextStyle(fontSize: 11.5, color: p.ink500)),
            ),
            children: [
              Text(body, style: TextStyle(fontSize: 11.5, color: p.ink700, height: 1.5)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: chips
                    .map((c) => ActionChip(
                          label: Text(c, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                          avatar: const Icon(Icons.description_outlined, size: 14),
                          onPressed: () => ScaffoldMessenger.of(context)
                              .showSnackBar(SnackBar(content: Text('Abriendo "$c"…'))),
                        ))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tramites extends StatelessWidget {
  final void Function(int index) onNavigateTab;
  const _Tramites({required this.onNavigateTab});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        Row(children: const [SectionTitle('Bloque trámites'), Spacer(), HuBadge('HU-002')]),
        _TramiteRow(
          title: 'Traslado entre EPS',
          subtitle: 'Formulario dinámico',
          hu: 'HU-008',
          buttonLabel: 'Iniciar',
          primary: true,
          onTap: () => showFormularioModal(context),
        ),
        _TramiteRow(
          title: 'Movilidad de régimen',
          subtitle: 'Redirección a SIISMED web',
          buttonLabel: 'Ir',
          primary: false,
          onTap: () => ScaffoldMessenger.of(context)
              .showSnackBar(const SnackBar(content: Text('Redirigiendo, tu sesión sigue activa…'))),
        ),
        _TramiteRow(
          title: 'Radicar otra solicitud',
          subtitle: 'Formulario + radicado',
          buttonLabel: 'Ver',
          primary: true,
          onTap: () => onNavigateTab(3),
        ),
        _TramiteRow(
          title: 'Actualización de datos de contacto',
          subtitle: 'Correo, teléfono y dirección',
          buttonLabel: 'Iniciar',
          primary: true,
          onTap: () => showContactoModal(context),
        ),
        _TramiteRow(
          title: 'Inclusión de beneficiario',
          subtitle: 'Novedad de núcleo familiar',
          buttonLabel: 'Iniciar',
          primary: true,
          onTap: () => showFormularioModal(context),
        ),
      ],
    );
  }
}

class _TramiteRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? hu;
  final String buttonLabel;
  final bool primary;
  final VoidCallback onTap;
  const _TramiteRow({
    required this.title,
    required this.subtitle,
    this.hu,
    required this.buttonLabel,
    required this.primary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InfoCard(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(title,
                            style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800, color: p.ink900)),
                      ),
                      if (hu != null) HuBadge(hu!),
                    ],
                  ),
                  Text(subtitle, style: TextStyle(fontSize: 11.5, color: p.ink500)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              height: 36,
              child: primary
                  ? ElevatedButton(onPressed: onTap, child: Text(buttonLabel))
                  : OutlinedButton(onPressed: onTap, child: Text(buttonLabel)),
            ),
          ],
        ),
      ),
    );
  }
}
