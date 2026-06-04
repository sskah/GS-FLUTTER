import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:coldorbit_medtrack/core/constants/app_colors.dart';
import 'package:coldorbit_medtrack/core/constants/app_strings.dart';
import 'package:coldorbit_medtrack/ui/components/cold_orbit_app_bar.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback? onBack;

  const ProfileScreen({super.key, this.onBack});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nomeController = TextEditingController(text: 'Ana Souza');
  final _idadeController = TextEditingController(text: '32');
  final _emailController = TextEditingController(
    text: 'ana.souza@coldorbit.com',
  );
  final _cargoController = TextEditingController(
    text: 'Responsável pela cadeia de frio',
  );
  final _telefoneController = TextEditingController(text: '(11) 99999-0000');

  static const List<String> _cargos = [
    'Responsável pela cadeia de frio',
    'Analista de logística médica',
    'Coordenador de monitoramento remoto',
  ];

  bool _notificacoesPush = true;
  bool _alertasCriticosEmail = false;
  bool _modoEdicao = false;

  @override
  void initState() {
    super.initState();
    _cargoController.text = _cargos.first;
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _idadeController.dispose();
    _emailController.dispose();
    _cargoController.dispose();
    _telefoneController.dispose();
    super.dispose();
  }

  void _salvar() {
    if (_formKey.currentState!.validate()) {
      setState(() => _modoEdicao = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Perfil atualizado com sucesso!')),
      );
    }
  }

  void _cancelar() {
    setState(() => _modoEdicao = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ColdOrbitAppBar(
        title: AppStrings.profileTitle,
        onBack: widget.onBack,
        actions: [
          if (!_modoEdicao)
            IconButton(
              icon: const Icon(Icons.edit),
              tooltip: 'Editar perfil',
              onPressed: () => setState(() => _modoEdicao = true),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        CircleAvatar(
                          radius: 52,
                          backgroundColor: AppColors.primary.withValues(
                            alpha: 0.12,
                          ),
                          child: const Icon(
                            Icons.person,
                            size: 56,
                            color: AppColors.primary,
                          ),
                        ),
                        if (_modoEdicao)
                          CircleAvatar(
                            radius: 16,
                            backgroundColor: AppColors.primary,
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _nomeController.text,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      _cargoController.text,
                      style: TextStyle(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'Dados pessoais',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _CampoTexto(
                        label: 'Nome completo',
                        controller: _nomeController,
                        icon: Icons.person_outline,
                        enabled: _modoEdicao,
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Informe o nome'
                            : null,
                      ),
                      const SizedBox(height: 12),
                      _CampoTexto(
                        label: 'Idade',
                        controller: _idadeController,
                        icon: Icons.cake_outlined,
                        enabled: _modoEdicao,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (v) {
                          if (v == null || v.isEmpty) return 'Informe a idade';
                          final idade = int.tryParse(v);
                          if (idade == null || idade < 18 || idade > 100) {
                            return 'Idade deve ser entre 18 e 100';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      _CampoTexto(
                        label: 'E-mail',
                        controller: _emailController,
                        icon: Icons.email_outlined,
                        enabled: _modoEdicao,
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Informe o e-mail';
                          }
                          if (!v.contains('@') || !v.contains('.')) {
                            return 'E-mail inválido';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      _CampoTexto(
                        label: 'Telefone',
                        controller: _telefoneController,
                        icon: Icons.phone_outlined,
                        enabled: _modoEdicao,
                        keyboardType: TextInputType.phone,
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Informe o telefone'
                            : null,
                      ),
                      const SizedBox(height: 12),
                      _CampoDropdown(
                        label: 'Cargo',
                        controller: _cargoController,
                        icon: Icons.badge_outlined,
                        enabled: _modoEdicao,
                        items: _cargos,
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _cargoController.text = value);
                          }
                        },
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Informe o cargo'
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
              if (_modoEdicao) ...[
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _cancelar,
                        child: const Text('Cancelar'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: _salvar,
                        child: const Text('Salvar'),
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 28),
              const Text(
                'Preferências',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Notificações push'),
                      subtitle: const Text(
                        'Receber avisos diretamente no aparelho',
                      ),
                      value: _notificacoesPush,
                      onChanged: (value) =>
                          setState(() => _notificacoesPush = value),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      title: const Text('Alertas críticos por e-mail'),
                      subtitle: const Text(
                        'Enviar e-mail quando houver alerta de severidade alta',
                      ),
                      value: _alertasCriticosEmail,
                      onChanged: (value) =>
                          setState(() => _alertasCriticosEmail = value),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CampoDropdown extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;
  final bool enabled;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final String? Function(String?)? validator;

  const _CampoDropdown({
    required this.label,
    required this.controller,
    required this.icon,
    required this.enabled,
    required this.items,
    required this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: items.contains(controller.text) ? controller.text : null,
      isExpanded: true,
      items: items
          .map(
            (item) => DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          )
          .toList(),
      selectedItemBuilder: (context) => items
          .map(
            (item) => Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          )
          .toList(),
      onChanged: enabled ? onChanged : null,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
        disabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
          ),
        ),
      ),
    );
  }
}

class _CampoTexto extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;
  final bool enabled;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;

  const _CampoTexto({
    required this.label,
    required this.controller,
    required this.icon,
    required this.enabled,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
        disabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
          ),
        ),
      ),
    );
  }
}
