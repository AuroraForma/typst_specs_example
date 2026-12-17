#import "template.typ": specifica, requisito

#show: specifica.with(
  progetto: "Portale vendite",
  versione: "1.2",
  destinatario: "Cliente",
  data: "2 ottobre 2026",
)

= Requisiti

#requisito("R1", "Report vendite del mese",
  dato: [un commerciale autenticato],
  quando: [apre il report del mese],
  allora: [lo vede in meno di *2 secondi*])

#requisito("R2", "Report da telefono",
  dato: [un commerciale in trasferta],
  quando: [apre il portale dal telefono],
  allora: [legge il report *senza zoom*])

= Fuori perimetro

- Export PDF dei report
