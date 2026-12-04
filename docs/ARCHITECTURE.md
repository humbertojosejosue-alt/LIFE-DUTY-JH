# LIFE DUTY JH — Arquitetura V0.3

## Objetivo
Base limpa de simulação de vida em mundo 3D, com geração procedural e sem modelos externos.

## Implementado nesta base
- Cena principal e iluminação.
- Distrito urbano procedural simples, com chão de terra, ruas, edifícios e colisões.
- Vegetação procedural: tufos individuais de relva, flores e árvores com troncos, ramos e copas em grupos de folhas.
- Corpo humanoide visual construído por primitivas 3D e controlado por pivôs.
- Movimento, corrida, salto, agachamento e câmaras alternáveis.
- Necessidades básicas, relógio, economia, carreira e salvamento em JSON.
- Ferimentos por regiões e reações simples a impactos.
- HUD e entrada móvel inicial.

## Limites conhecidos
- O corpo atual é um humanoide estilizado, não um modelo anatómico realista.
- A cápsula de CharacterBody3D é a colisão principal; hitboxes físicas por osso ainda não estão implementadas.
- Não há ragdoll articulado completo, IK, retargeting ou animações profissionais.
- O joystick é uma implementação inicial e precisa de ensaio em diferentes resoluções.
- NPCs têm movimento simples; não possuem ainda memória social ou IA complexa.
- O distrito é uma demonstração procedural, não uma cidade completa.
- O workflow incluído valida o projeto; não exporta APK automaticamente.

## Próximos módulos
1. Rig de esqueleto e animações com AnimationTree.
2. Hitboxes por região e ragdoll com PhysicalBoneSimulator3D.
3. Controlo móvel testado em dispositivo.
4. Interiores e interações contextuais.
5. NPCs, famílias, rotinas, empregos e relações.
6. Hospital, polícia, lojas, quartel e missões.
7. Exportação Android com templates, SDK e assinatura configurados.
