import AustrianLawLean.KSchG.Ruecktritt

/-!
# Praxisfall 6: Verbraucher verkauft sein Auto zu Hause an einen Unternehmer, hat den Kontakt angebahnt und kann nicht nach § 3 KSchG zurücktreten

Der OGH wendet § 3 KSchG auch auf den verkaufenden Verbraucher an, versagt ihm den Rücktritt aber, weil er das Geschäft selbst angebahnt hat; das
Modell kommt mit der Anbahnung als Parameter zum selben Ergebnis.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** OGH 10 Ob 7/22k, 24. 5. 2022 (Urteil, Revision des Verbrauchers nicht Folge gegeben)
* **ECLI:** ECLI:AT:OGH0002:2022:0100OB00007.22K.0524.000
* **RIS-Dokumentnummer:** JJT_20220524_OGH0002_0100OB00007_22K0000_000
* **Angewandte Rechtssätze:** RS0065497 (`JJR_19820630_OGH0002_0010OB00637_8200000_001`, 14 Entscheidungen): „Unter Anbahnen ist ein Verhalten zu
  verstehen, durch das dem Unternehmer gegenüber zum Ausdruck gebracht wird, daß man in Verhandlungen zwecks Abschlusses eines bestimmten Geschäftes
  treten wolle.“ RS0119797 (`JJR_20050216_OGH0002_0030OB00112_04Y0000_001`, 5 Entscheidungen): „Eine kongruente Anbahnung iSd § 3 Abs 3 Z 1 KSchG
  liegt nur dann vor, wenn der Verbraucher gegenüber dem späteren Vertragspartner zum Ausdruck bringt, in Verhandlungen zum Abschluss eines konkret
  bestimmten Rechtsgeschäfts treten zu wollen.“ RS0079254 (`JJR_19821124_OGH0002_0030OB00669_8200000_007`, 7 Entscheidungen): Eine Anbahnung liege vor,
  „wenn ein Verbraucher sich auf Grund einer Zeitungsanzeige, in welcher ein Kraftfahrzeug zum Verkauf angeboten war, telefonisch beim Unternehmer
  meldet“.
* **Tragende Stelle (RIS-Volltext, Rz 24 und 25):** „§ 3 Abs 3 Z 1 KSchG schließt das vom Beklagten in Anspruch genommene Rücktrittsrecht aus, wenn der
  Verbraucher selbst die geschäftliche Verbindung mit dem Unternehmer zwecks Schließung dieses Vertrags angebahnt hat.“ Und: „Wenn T* daher im
  Einverständnis mit dem Beklagten (allenfalls auch nur bei Gelegenheit) Interessenten die Kaufmöglichkeit bekannt gab, ging die Anbahnungshandlung vom
  Beklagten selbst aus, der sich mit T* insofern eines ihm zuzurechnenden Dritten bediente.“ („T*“ ist im RIS anonymisiert, hier: Person A.)

## Sachverhalt

Ein Verbraucher (der Verkäufer) veräußerte als Verlassenschaftskurator und späterer Erbe ein Fahrzeug aus dem Nachlass seines Vaters. Person A wollte es
kaufen, einigte sich aber nicht über den Preis; Person A bot an, mögliche Käufer zu nennen, womit der Verbraucher einverstanden war. Person A erzählte
einem Unternehmer (dem Käufer, einem Einzelunternehmer) davon und fragte den Verbraucher, ob die Telefonnummer an diesen Interessenten weitergegeben
werden dürfe; der Verbraucher stimmte zu. Der Unternehmer rief an, am 19. 6. 2020 folgte der Preis per Nachricht, am 21. 6. 2020 einigten sie sich nach einer
Probefahrt am Wohnsitz des Verbrauchers auf 11.500 Euro und unterschrieben dort ein vorgefertigtes Kaufvertragsformular. Über ein Rücktrittsrecht wurde
der Verbraucher nicht belehrt. Am 5. 11. 2020 erklärte er den Rücktritt nach § 3 KSchG.

## Wertungen des Gerichts

* Unstrittig und vom Gericht zugrunde gelegt: Der Käufer ist Unternehmer, der Verkäufer Verbraucher, es liegt ein Haustürgeschäft nach § 3 Abs 1 KSchG
  vor, und der Rücktritt erfolgte innerhalb der Fristen (Rz 14). Im Modell: `verbrauchergeschaeft := true`, `ort := .ausserhalb` (der Vertrag wurde am
  Wohnsitz des Verbrauchers unterschrieben, Rz 4), Rücktritt am 5. 11. 2020 rechtzeitig.
* § 3 KSchG gilt auch für den verkaufenden Verbraucher („vertauschte Parteirollen“, Rz 22); das Modell kennt keine Rollen, nur das Verbrauchergeschäft.
* Die Anbahnung durch den Verbraucher ist **kongruent** und liegt vor (Rz 25): Wertung des Gerichts, im Modell `verbraucherAnbahnung := true`.

## Ergebnis

Spruch: Der Revision des Verbrauchers wird nicht Folge gegeben; er kann sich auf den Rücktritt nicht stützen. Modell: kein Rücktrittsrecht nach § 3 KSchG
(`hatRuecktrittsrecht = false`), obwohl Verbrauchergeschäft, Ort und Frist erfüllt sind. Das Gegenstück zeigt, dass allein die Anbahnung den Ausschlag gibt.
Modell und Gericht stimmen überein.

## Verwendete Module

* `AustrianLawLean.KSchG.Ruecktritt`: `Geschaeft`, `hatRuecktrittsrecht`, `ausnahmeAbs3`, `Fristlage`, `rechtzeitig`.

## Nicht nachgerechnet

Der Obersatz, dass § 3 KSchG bei vertauschten Parteirollen anwendbar ist (das Modell hat dafür keinen Schalter, die Anwendung ist durch das
Verbrauchergeschäft vorgegeben); das FAGG (hier nicht anwendbar, Rz 17); Zug um Zug Herausgabe gegen Kaufpreis; Kosten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.KschgRuecktritt1

open AustrianLawLean.KSchG.Ruecktritt
open AustrianLawLean.AVG.Fristen

/-- Der Sachverhalt: Verbrauchergeschäft, am Wohnsitz des Verbrauchers geschlossen, Kaufpreis 11.500 Euro, der Verbraucher hat angebahnt. -/
def fahrzeugverkauf : Geschaeft :=
  { verbrauchergeschaeft := true, ort := .ausserhalb, verbraucherAnbahnung := true, entgeltCent := 1150000 }

/-- Vertragsabschluss am 21. 6. 2020; der Verkäufer erlangt keinen Besitz an einer Ware, es gibt keine Urkunde mit Belehrung. -/
def fristen : Fristlage := { vertragstag := tagNr 2020 6 21 }

/-- **Frage:** Hat der verkaufende Verbraucher, der den Kontakt zum Käufer durch Person A als Vermittler angebahnt hat, ein Rücktrittsrecht nach § 3 KSchG? **Antwort:** Nein, die Anbahnung nach § 3 Abs 3 Z 1 KSchG schließt es aus; so hat es der OGH entschieden (10 Ob 7/22k). -/
theorem fahrzeugverkauf_wie_entschieden : hatRuecktrittsrecht fahrzeugverkauf = false := by
  decide

/-- **Frage:** Hätte er ein Rücktrittsrecht gehabt, wenn der Unternehmer den Kontakt hergestellt hätte, und wäre sein Rücktritt am 5. 11. 2020 rechtzeitig gewesen? **Antwort:** Ja, ohne die Anbahnung greift im Modell keine Ausnahme des § 3 Abs 3 KSchG, und die Frist (ohne Belehrung zwölf Monate und 14 Tage) war am 5. 11. 2020 noch offen; das ist eine Rechnung des Modells, die Frist war nach dem Gericht unstrittig gewahrt. -/
theorem fahrzeugverkauf_gegenstueck :
    hatRuecktrittsrecht { fahrzeugverkauf with verbraucherAnbahnung := false } = true ∧
    rechtzeitig fristen (tagNr 2020 11 5) = true := by
  decide

end AustrianLawLean.Praxisfaelle.KschgRuecktritt1
