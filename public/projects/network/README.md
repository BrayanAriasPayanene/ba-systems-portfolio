# BA Network Infrastructure v1
Laboratorio educativo HTML/CSS/JavaScript sin dependencias. Abre index.html en el navegador. No realiza conexiones, cambios de red ni comandos reales. Las VLAN nuevas duran la sesión; exporta los resultados antes de cerrar.
## Prácticas
1. Calcula 192.168.10.35/24: red .0, broadcast .255, 254 hosts.
2. Calcula 192.168.20.70/26: red .64, broadcast .127, 62 hosts.
3. Simula comunicación entre VLAN 10 y 20 con y sin routing.
4. Agrega VLAN 50 COMERCIAL, octeto 50. Exporta CSV y TXT.
5. Reproduce la topología en Packet Tracer: router con G0/0, switch 2960, un PC por VLAN, enlace trunk y puertos access. Usa IP .10, máscara /24 y gateway .1 en cada PC. Ajusta nombres de interfaces al modelo. Pega por separado los bloques de router y switch únicamente en el laboratorio. Comprueba show vlan brief, show interfaces trunk, show ip interface brief y ping.
6. Documenta capturas y resultados reales antes de incluir el proyecto en el portafolio.
## Límites
Simulación lógica, no emulación de IOS; sin Internet, ACL, NAT, DHCP ni IPv6. Los comandos son ejemplos para una topología nueva de laboratorio. No aplicarlos a equipos corporativos o domésticos. El generador admite hasta 24 puertos FastEthernet.
