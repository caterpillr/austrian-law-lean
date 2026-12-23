import AustrianLawLean.Grundlagen.Datum

/-!
# Notariatstarifgesetz (NTG): Wertgebühr (§§ 17a, 18 Abs 1), Ermäßigung (§ 4), Aufrundung (§ 11), Zeitgebühr (§ 26)

Fassung: RIS, Gesamte Rechtsvorschrift für Notariatstarifgesetz (Gesetzesnummer 10002267, BGBl. Nr. 576/1973),
Fassung vom 22. Dezember 2026, CC BY 4.0. Dokumentnummern (NOR): § 4 NOR40220772; § 11 NOR40022019;
§ 17a NOR40023533; § 18 NOR40022020; § 26 NOR40022038.

Zitate (Wortlaut der Norm, Anmerkungen des RIS nicht mitgezitiert):
* **§ 4 Z 1 NTG:** „Die tarifmäßige Wertgebühr ermäßigt sich auf die Hälfte, wenn der Notar 1. zur Errichtung eines
  Notariatsaktes einen ihm von der Partei beigestellten endgültigen schriftlichen Entwurf verwenden kann, der,
  abgesehen von den durch die Notariatsform bedingten Zusätzen, keine Änderung oder Ergänzung erfordert“
* **§ 11 NTG:** „Gebührenbeträge sind auf volle 10 Cent aufzurunden.“
* **§ 17a NTG:** „Soweit in diesem Abschnitt innerhalb eines betragsmäßig umgrenzten Bemessungsgrundlagenrahmens
  eine Steigerung der Entlohnung in Abhängigkeit von einem angefangenen weiteren Eurobetrag angeordnet wird, tritt
  eine weitere Steigerung dann nicht mehr ein, wenn die sich rechnerisch ergebende letzte Steigerungsstufe dieses
  Rahmens weniger als 50 vH des Steigerungsbetrags ausmacht. In diesem Fall erhöht sich die letzte
  Bemessungsgrundlagenstufe um den jeweiligen Restbetrag.“
* **§ 18 Abs 1 NTG:** „Für zweiseitige Rechtsgeschäfte, soweit sie nicht unter die §§ 19, 20 oder 22 fallen, beträgt
  die Wertgebühr bei einer Bemessungsgrundlage“ … „für je angefangene weitere 70 Euro“ (Z 3; die übrigen Stufen nach
  demselben Muster) … „jedoch nie mehr, als einer Bemessungsgrundlage von 3 633 640 Euro entspräche.“
* **§ 26 NTG:** „für jede, wenn auch bloß angefangene halbe Stunde“ (der Betrag steht in der Anmerkung 1).

Beträge: Die Grundbeträge im Wortlaut von § 18 und § 26 gelten nicht mehr. Die Anmerkungen des RIS
(Anm. 1 bis 9 zu § 18, Anm. 1 zu § 26) geben die Beträge „ab 1.5.2023“ nach BGBl. II Nr. 132/2023 an; das Modell
rechnet mit diesen Beträgen (in Cent). Der Gesetzeskopf im RIS (‚§ 0‘, abgefragt am 23. Dezember 2026) nennt
als Betragsanpassungen nur BGBl. II Nr. 218/2010 und BGBl. II Nr. 132/2023, keine spätere.

Geltung der Beträge: BGBl. II Nr. 132/2023 § 2 (Gesetzesnummer 20012556, `NOR40260887`):
„(1) Diese Verordnung tritt mit 1. Mai 2023 in Kraft. (2) Sie ist auf Tätigkeiten der Notare anzuwenden, die nach dem
30. April 2023 bewirkt werden.“ `wertgebuehr`, `gebuehrNachErmaessigung` und `zeitgebuehr` nehmen den Tag, an dem die
Tätigkeit bewirkt wird, und geben davor `none` (die Beträge 2010 der Anmerkungen sind nicht modelliert).

## Rechtsprechung

Abgefragt: Oberster Gerichtshof, Rechtssätze mit der Norm „NTG“ (27 Treffer, alle gelesen, Normen-Liste). Keiner
verweist auf § 4, § 11, § 18 oder § 26; die Treffer betreffen §§ 1, 2, 3, 5, 7, 8, 9, 12 und 13 NTG.
Abgefragt außerdem (23. Dezember 2026): Rechtssätze zu ‚NTG §17a‘ und ‚NTG §18‘ (keine Treffer) und die
Entscheidungstexte der ordentlichen Gerichte mit dem Suchwort ‚Notariatstarif‘ (21 Treffer), maschinell nach den
modellierten Stellen durchsucht, nicht vollständig gelesen; keine Fundstelle zu § 17a.

* OGH 6. 9. 1988, 6 Ob 636/88 (ECLI:AT:OGH0002:1988:0060OB00636.88.0906.000): gibt wieder, dass ein
  Sachverständiger für einen Vertragsentwurf Gebühren nach § 18 NTG angesetzt hat; zu Stufen und Beträgen
  nichts entnommen.
* OGH 4. 11. 1976, 7 Ob 679/76 (ECLI:AT:OGH0002:1976:0070OB00679.76.1104.000): gibt die Ansicht der
  Vorinstanz wieder, dass für die Besorgung eines Grundbuchsauszugs nur eine Zeitgebühr nach § 26 NTG in
  Betracht kommt.

Entscheidungstexte mit dem Suchwort ‚Notariatstarifgesetz‘ beim Verwaltungsgerichtshof (2 Treffer, nach den
Normlisten Gerichts- und Grunderwerbsteuerrecht) und beim Verfassungsgerichtshof (1 Treffer, Umsatzsteuer),
abgefragt am 23. Dezember 2026, nur nach Normliste eingeordnet. Ein Rechtssatz zu § 18 und den Anmerkungen ist
damit nicht bekannt; die Befunde unten stützen sich allein auf den Wortlaut.

## Befunde

* **Der Grundbetrag im Wortlaut ist nicht der geltende Betrag.** Die Wertgebühr für eine Bemessungsgrundlage bis
  70 Euro ist im Text „7,60 Euro“, die Anmerkung nennt seit 1. Mai 2023 12 Euro. Das Modell nimmt die Anmerkungen
  (`wertgebuehrBetrag`); wer nur den Grundtext liest, rechnet falsch.
* **§ 17a streicht in vier Rahmen der Z 3 bis Z 10 die letzte Stufe (`restbetrag_ohne_steigerung`).** Von 150 bis 1 090 Euro
  bleiben nach 13 vollen Schritten zu 70 Euro nur 30 Euro, weniger als die Hälfte: Zwischen 1 060 und 1 090 Euro
  steigt die Gebühr nicht; darüber steigt sie im nächsten Rahmen wieder. Dasselbe gilt für die Rahmen bis 2 180, bis 4 360 und von 21 800 bis 72 670 Euro. Wer nur
  § 18 liest, rechnet für eine Bemessungsgrundlage von 1 500 Euro 181,20 statt 174,30 Euro.
* **Die Deckelung liegt bei 15 776,80 Euro, nach der Gegenlesart bei 15 927,90 Euro (`wertgebuehr_deckel_allgemein`, `lesarten_deckelung`).**
* **Die Ermäßigung mit Aufrundung zeigt den Unterschied von Halbieren und Aufrunden.** Die Wertgebühr von 23,70 Euro
  wird bei § 4 Z 1 zu 11,85 Euro; § 11 rundet auf 11,90 Euro auf (`ermaessigung_rundet_auf`). Die Lesart ‚Aufrundung
  erst auf den ermäßigten Betrag‘ ist unten als Annahme genannt.
* **Die Zeitgebühr zählt angefangene halbe Stunden, nicht Minuten.** 30 Minuten kosten 12,90 Euro, 31 Minuten schon
  25,80 Euro (`zeitgebuehr_grenzen`). Sie ist monoton in der Dauer (`zeitgebuehr_monoton`, bewiesen für jede Dauer).

## Annahmen und Lesarten

* **Lesart: Aufrundung nach § 11 auf den ermäßigten Betrag.** Der Wortlaut sagt „ermäßigt sich auf die Hälfte“ und § 11
  rundet „Gebührenbeträge“. Das Modell rundet den halbierten Betrag, nicht die volle Gebühr vor der Halbierung.
* **Lesart: ‚Steigerungsbetrag‘ in § 17a ist der angefangene weitere Eurobetrag** (die Breite der Stufe): Die
  letzte Stufe entfällt, wenn der Rest des Rahmens kleiner ist als die Hälfte dieser Breite. § 17a gilt für
  ‚diesen Abschnitt‘; das RIS zeigt ihn vor der Überschrift des II. Abschnitts, eingefügt wurde er nach ihr: ‚Im II. Abschnitt
  wird nach der Überschrift "Tarif" der folgende § 17a samt Überschrift eingefügt‘ (RV 760 BlgNR XXI. GP, Art. III Z 1). Er
  gilt also für die Rahmen des § 18.
* **Materialien zu § 17a** (ErläutRV 760 BlgNR XXI. GP, zu Art. II und III,
  https://www.parlament.gv.at/dokument/XXI/I/760/imfname_602897.pdf): ‚Auch diese allgemeinen Regelungen haben primär den
  Zweck, eine im Verhältnis zur bisherigen Rechtslage eintretende Erhöhung der Bemessungsgrundlagen-Steigerungsstufen, und damit
  eine ungewollte Erhöhung der Tarife zu vermeiden. Durch die gewählte Formulierung wird aber auf der anderen Seite auch
  verhindert, dass eine - ebenfalls ungewollte - Verringerung der Bemessungsgrundlagenstufen, und somit eine Honorarkürzung
  eintritt.‘
* **Lesart: Auch Z 11 ist bis 3 633 640 Euro ein umgrenzter Rahmen.** Nach 40 vollen Schritten zu 72 670 Euro bleiben nur
  110 Euro; § 17a streicht diesen 41. Schritt. Dafür spricht der Zweck in den Erläuterungen (keine zusätzlichen Stufen durch
  die Glättung). Gegenlesart: Z 11 selbst nennt keine Obergrenze, die 3 633 640 Euro begrenzen nur die Gebühr; dann zählt
  der angefangene 41. Schritt (`wertgebuehrDeckelWeit`). Rechtsprechung dazu ist nicht bekannt.
* **Lesart: die Fälle des § 4 sind abschließend.** Der Text nennt die drei Fälle als Bedingungen der Ermäßigung. Ohne
  einen davon bleibt es bei der vollen Gebühr. Das ist der Umkehrschluss zum Wortlaut „ermäßigt sich … wenn“ und
  keine Aussage über andere Fälle, die der Text nicht nennt.
* **Tatsachen als Eingaben.** Die drei Voraussetzungen des § 4 sind Eingaben ohne Voreinstellung (`Ermaessigung`). Ob
  der Entwurf „keine Änderung oder Ergänzung erfordert“ (Z 1) oder das Formblatt „ohne wesentliche Änderung“ verwendet
  wird (Z 3), ist eine Tatfrage, die das Modell nicht prüft.
* **Anwendungsbereich als Eingabe.** Die Funktion `wertgebuehrBetrag` setzt ein zweiseitiges Rechtsgeschäft voraus, das nicht unter §§ 19, 20 oder 22 fällt und nicht § 18 Abs 2 (Land- und Forstwirtschaft) unterliegt, ohne Erhöhung nach § 3. Ob das zutrifft, ist eine Tatfrage des Aufrufers und wird nicht geprüft.
* **Beträge in Cent (`Nat`).** 12 Euro sind 1 200 Cent, 3 633 640 Euro sind 363 364 000 Cent.
* **Bemessungsgrundlage 0** fällt unter die erste Stufe („bis einschließlich 70 Euro“), die Gebühr ist 12 Euro. Das
  folgt dem Wortlaut; ob eine Tätigkeit ohne Wert überhaupt eine Wertgebühr auslöst, sagt § 5 und ist nicht modelliert.

## Nicht modelliert

* § 3 (Erhöhung der Wertgebühr bis höchstens auf das Doppelte und der Zuschlag um die Hälfte für Zeiten zwischen 18 und
  8 Uhr, an Samstagen, Sonntagen und Feiertagen) und § 4a (Behinderung einer Partei).
* § 5 (Bemessung der Wertgebühr, Abs 1 bis 10 einschließlich Gesellschaftsgründung und Wertpapiere) und § 6 (Zeitgebühr
  und Gang zur Partei); § 7 bis § 9 (mehrere Rechtsgeschäfte, unvollendete Tätigkeiten, unwirksame Urkunden).
* § 18 Abs 2 (Liegenschaften der Land- und Forstwirtschaft) und die Tarife der §§ 19, 20, 20a, 21, 22, 23, 24, 25 (Darlehen,
  Vollmachten, Feilbietung, Protest, Verwahrung, Beglaubigung).
* § 28 (Vervielfachung der Zeitgebühr für bestimmte Tätigkeiten, etwa das Dreifache bei letztwilligen Anordnungen, das Vierfache
  bei Schenkungs- und Erbverträgen und Ehepakten, das Sechsfache bei sonstigen Verträgen, das Achtfache bei
  Beurkundungen nach §§ 87 und 88 Notariatsordnung); die Zeitgebühr nach § 26 gilt dort nur als Grundbetrag.
* § 10 (Ersatz der Barauslagen und der Umsatzsteuer), §§ 12 bis 17 (Zahlungspflicht, Verzeichnis, Gütliche Vermittlung),
  §§ 27, 29 bis 35 (Gebühren für mehrere Notare, Entfernung, Schreib- und Abschriftengebühren, Zuschläge durch Verordnung).
* Die Beträge für Tätigkeiten bis 30. April 2023 (Anmerkungen, ab 1. August 2010 nach BGBl. II Nr. 218/2010) und das Übergangsrecht (Art. IV aus BGBl. I Nr. 132/2001: anzuwenden auf
  Leistungen nach dem 31. Dezember 2001; Art. XII und § 36a).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Z 1 bis 3, § 11, § 17a, § 18 Abs 1 Z 1 bis 11 und Deckel, § 26 NTG (Stufen der Wertgebühr, Zeitgebühr) | `restbetrag_ohne_steigerung`, `lesarten_deckelung`, `ermaessigung_rundet_auf`, `zeitgebuehr_monoton`

namespace AustrianLawLean.NTG.Tarif

open AustrianLawLean.Grundlagen

/-! ## Stichtag (BGBl. II Nr. 132/2023 § 2) -/

/-- Die Beträge gelten für Tätigkeiten, „die nach dem 30. April 2023 bewirkt werden“. Ein ungültiges Datum zählt nie. -/
def geltend (bewirkt : Datum) : Bool :=
  bewirkt.gueltig && Datum.le ⟨2023, 5, 1⟩ bewirkt

/-! ## Wertgebühr (§ 18 Abs 1 Z 1 bis 11) -/

/-- Die Rahmen des § 18 Abs 1 Z 3 bis Z 11, in Cent (Z 11 bis zur Deckelung, Lesart im Kopf):
(über, bis einschließlich, je angefangene weitere Bemessungsgrundlage, um so viel mehr).
Beträge nach den Anmerkungen zu § 18 ab 1. Mai 2023 (BGBl. II Nr. 132/2023). -/
def stufen : List (Nat × Nat × Nat × Nat) :=
  [ (15000, 109000, 7000, 690),
    (109000, 218000, 18000, 2030),
    (218000, 436000, 36000, 2990),
    (436000, 727000, 73000, 5020),
    (727000, 2180000, 182000, 6300),
    (2180000, 7267000, 363000, 7560),
    (7267000, 36336000, 727000, 15110),
    (36336000, 72673000, 3634000, 15110),
    (72673000, 363364000, 7267000, 15110) ]

/-- Deckelung: „jedoch nie mehr, als einer Bemessungsgrundlage von 3 633 640 Euro entspräche“ (§ 18 Abs 1), in Cent. -/
def deckelung : Nat := 363364000

/-- Angefangene Schritte eines Rahmens bis zur Bemessungsgrundlage `b` (ohne § 17a). -/
def schritte (b unten oben schritt : Nat) : Nat :=
  (min b oben - unten + schritt - 1) / schritt

/-- § 17a: Höchstzahl der Schritte eines umgrenzten Rahmens. Ein Rest von mindestens der halben Stufenbreite
zählt als Schritt, ein kleinerer nicht (Lesart, siehe Kopf; alle Breiten sind in Cent gerade). -/
def hoechstSchritte (unten oben schritt : Nat) : Nat :=
  (oben - unten + schritt / 2) / schritt

/-- Zuschlag eines umgrenzten Rahmens nach § 18 Abs 1 mit § 17a. -/
def zuschlag (b : Nat) (stufe : Nat × Nat × Nat × Nat) : Nat :=
  match stufe with
  | (unten, oben, schritt, betrag) => min (schritte b unten oben schritt) (hoechstSchritte unten oben schritt) * betrag

/-- § 18 Abs 1 mit § 17a: Wertgebühr (Beträge ab 1. Mai 2023) für zweiseitige Rechtsgeschäfte in Cent.
Bis einschließlich 70 Euro 12 Euro (Z 1), über 70 bis einschließlich 150 Euro 23,70 Euro (Z 2), dann die Rahmen der
Z 3 bis Z 11, die Z 11 bis zur Deckelung (Lesart). -/
def wertgebuehrBetrag (b : Nat) : Nat :=
  let b' := min b deckelung
  if b' ≤ 7000 then 1200
  else if b' ≤ 15000 then 2370
  else 2370 + (stufen.map (zuschlag b')).foldr (· + ·) 0

/-- Gegenlesart an der Deckelung: Die Z 11 ist kein umgrenzter Rahmen, § 17a gilt dort nicht; jeder angefangene Schritt zählt. -/
def wertgebuehrDeckelWeit (b : Nat) : Nat :=
  let b' := min b deckelung
  if b' ≤ 72673000 then wertgebuehrBetrag b
  else wertgebuehrBetrag 72673000 + schritte b' 72673000 deckelung 7267000 * 15110

/-- Wertgebühr für eine am Tag `bewirkt` bewirkte Tätigkeit; vor dem 1. Mai 2023 und bei ungültigem Datum `none`. -/
def wertgebuehr (bewirkt : Datum) (b : Nat) : Option Nat :=
  if geltend bewirkt then some (wertgebuehrBetrag b) else none

/-- Ausgewiesen (entfaltet die Definition): Ab dem 1. Mai 2023 gilt der Betrag des § 18 Abs 1. -/
theorem wertgebuehr_ab_stichtag (d : Datum) (b : Nat) (h : geltend d = true) :
    wertgebuehr d b = some (wertgebuehrBetrag b) := by simp [wertgebuehr, h]

/-- Stichtag beidseitig: Am 30. April 2023 bewirkt gibt es keinen Betrag, am 1. Mai 2023 schon; ungültige Daten nie. -/
theorem stichtag_ntg :
    wertgebuehr ⟨2023, 4, 30⟩ 150000 = none ∧ wertgebuehr ⟨2023, 5, 1⟩ 150000 = some 17430 ∧
    wertgebuehr ⟨2024, 2, 30⟩ 150000 = none ∧ geltend ⟨2022, 12, 31⟩ = false ∧ geltend ⟨2024, 1, 1⟩ = true := by
  decide

/-- Grenzen beidseitig: 70 Euro und 70,01 Euro, 150 Euro und 150,01 Euro, 1 090 Euro und 1 090,01 Euro. -/
theorem wertgebuehr_grenzen :
    wertgebuehrBetrag 7000 = 1200 ∧ wertgebuehrBetrag 7001 = 2370 ∧
    wertgebuehrBetrag 15000 = 2370 ∧ wertgebuehrBetrag 15001 = 3060 ∧
    wertgebuehrBetrag 109000 = 11340 ∧ wertgebuehrBetrag 109001 = 13370 := by
  decide

/-- Dieselbe Grenzprüfung an den weiteren Stufengrenzen: 2 180 Euro, 72 670 Euro und 726 730 Euro. -/
theorem wertgebuehr_grenzen_hoch :
    wertgebuehrBetrag 218000 = 23520 ∧ wertgebuehrBetrag 218001 = 26510 ∧
    wertgebuehrBetrag 7267000 = 217780 ∧ wertgebuehrBetrag 7267001 = 232890 ∧
    wertgebuehrBetrag 72673000 = 973280 ∧ wertgebuehrBetrag 72673001 = 988390 := by
  decide

/-- § 17a an beiden Fällen: Im Rahmen bis 1 090 Euro (Rest 30 von 70 Euro) bringt der Betrag über 1 060 Euro
keine weitere Steigerung; im Rahmen bis 7 270 Euro (Rest 720 von 730 Euro) bringt der angefangene Rest eine. -/
theorem restbetrag_ohne_steigerung :
    wertgebuehrBetrag 106000 = 11340 ∧ wertgebuehrBetrag 106001 = 11340 ∧
    wertgebuehrBetrag 655000 = 56520 ∧ wertgebuehrBetrag 655001 = 61540 := by
  decide

/-- Jeder Rahmen der Z 3 bis Z 11: erster Cent über der unteren Grenze, letzter Cent der ersten Stufe und erster Cent
der zweiten Stufe (§ 18 Abs 1). -/
theorem wertgebuehr_stufenpunkte :
    wertgebuehrBetrag 15001 = 3060 ∧ wertgebuehrBetrag 22000 = 3060 ∧ wertgebuehrBetrag 22001 = 3750 ∧
    wertgebuehrBetrag 109001 = 13370 ∧ wertgebuehrBetrag 127000 = 13370 ∧ wertgebuehrBetrag 127001 = 15400 ∧
    wertgebuehrBetrag 218001 = 26510 ∧ wertgebuehrBetrag 254000 = 26510 ∧ wertgebuehrBetrag 254001 = 29500 ∧
    wertgebuehrBetrag 436001 = 46480 ∧ wertgebuehrBetrag 509000 = 46480 ∧ wertgebuehrBetrag 509001 = 51500 ∧
    wertgebuehrBetrag 727001 = 67840 ∧ wertgebuehrBetrag 909000 = 67840 ∧ wertgebuehrBetrag 909001 = 74140 ∧
    wertgebuehrBetrag 2180001 = 119500 ∧ wertgebuehrBetrag 2543000 = 119500 ∧ wertgebuehrBetrag 2543001 = 127060 ∧
    wertgebuehrBetrag 7267001 = 232890 ∧ wertgebuehrBetrag 7994000 = 232890 ∧ wertgebuehrBetrag 7994001 = 248000 ∧
    wertgebuehrBetrag 36336001 = 837290 ∧ wertgebuehrBetrag 39970000 = 837290 ∧ wertgebuehrBetrag 39970001 = 852400 ∧
    wertgebuehrBetrag 72673001 = 988390 ∧ wertgebuehrBetrag 79940000 = 988390 ∧ wertgebuehrBetrag 79940001 = 1003500 := by
  decide

/-- Die Deckelung für jede Bemessungsgrundlage ab 3 633 640 Euro (363 364 000 Cent): die Gebühr bleibt 15 776,80 Euro. -/
theorem wertgebuehr_deckel_allgemein (b : Nat) (h : deckelung ≤ b) : wertgebuehrBetrag b = 1577680 := by
  have hm : min b deckelung = deckelung := Nat.min_eq_right h
  simp only [wertgebuehrBetrag, hm]
  decide

/-- Anwendung auf 4 Millionen Euro. -/
example : wertgebuehrBetrag 400000000 = 1577680 := wertgebuehr_deckel_allgemein _ (by decide)

/-- Die beiden Lesarten an der Deckelung: 15 776,80 Euro (Z 11 als Rahmen) oder 15 927,90 Euro. Bis zum Ende des 40. Schritts
(3 633 530 Euro) stimmen sie überein. -/
theorem lesarten_deckelung :
    wertgebuehrBetrag deckelung = 1577680 ∧ wertgebuehrDeckelWeit deckelung = 1592790 ∧
    wertgebuehrBetrag 363353000 = 1577680 ∧ wertgebuehrDeckelWeit 363353000 = 1577680 := by
  decide

/-- Gegenlesart an der Deckelung: Jeder angefangene Schritt von 72 670 Euro über 726 730 Euro zählt (beidseitig an der
ersten Stufengrenze). -/
example : wertgebuehrDeckelWeit 79940000 = 988390 ∧ wertgebuehrDeckelWeit 79940001 = 1003500 := by decide

/-- Beispiel: Bemessungsgrundlage 1 500 Euro (150 000 Cent) ergibt 174,30 Euro. -/
example : wertgebuehrBetrag 150000 = 17430 := by decide

/-! ## Ermäßigung (§ 4) und Aufrundung (§ 11) -/

/-- § 11: „Gebührenbeträge sind auf volle 10 Cent aufzurunden.“ -/
def aufrunden10 (c : Nat) : Nat := (c + 9) / 10 * 10

/-- § 11: Ein Cent wird auf zehn Cent aufgerundet, volle zehn Cent bleiben. -/
example : aufrunden10 1 = 10 ∧ aufrunden10 10 = 10 ∧ aufrunden10 11 = 20 := by decide

/-- Die drei Fälle des § 4 Z 1 bis Z 3 als Tatsachen. Keine Voreinstellung: jede Angabe trägt der Aufrufer. -/
structure Ermaessigung where
  /-- § 4 Z 1: endgültiger schriftlicher Entwurf der Partei für einen Notariatsakt, der abgesehen von den durch die Notariatsform bedingten Zusätzen keine Änderung oder Ergänzung erfordert. -/
  entwurfBeigestellt : Bool
  /-- § 4 Z 2: Privaturkunde über ein Geschäft nach §§ 18 bis 20 und 22 nach § 54 Notariatsordnung bekräftigt. -/
  privaturkundeBekraeftigt : Bool
  /-- § 4 Z 3: Formblatt einer Gebietskörperschaft oder unter öffentlicher Aufsicht stehenden Kreditinstituts oder Versicherungsunternehmung, das der Notar ohne wesentliche Änderung oder Ergänzung verwenden kann. -/
  formblattVerwendbar : Bool

/-- Ob einer der drei Fälle des § 4 vorliegt (Lesart: die Aufzählung ist abschließend). -/
def Ermaessigung.trifft (e : Ermaessigung) : Bool :=
  e.entwurfBeigestellt || e.privaturkundeBekraeftigt || e.formblattVerwendbar

/-- § 4 mit § 11 auf den Betrag: Liegt einer der Fälle vor, wird die Wertgebühr halbiert und auf volle 10 Cent
aufgerundet (Lesart); sonst gilt die volle Wertgebühr des § 18 Abs 1. -/
def ermaessigterBetrag (e : Ermaessigung) (b : Nat) : Nat :=
  if e.trifft then aufrunden10 (wertgebuehrBetrag b / 2) else wertgebuehrBetrag b

/-- Gebühr nach § 4 für eine am Tag `bewirkt` bewirkte Tätigkeit; vor dem 1. Mai 2023 `none`. -/
def gebuehrNachErmaessigung (bewirkt : Datum) (e : Ermaessigung) (b : Nat) : Option Nat :=
  if geltend bewirkt then some (ermaessigterBetrag e b) else none

/-- Ohne Fall des § 4 bleibt die volle Gebühr. -/
def keinFall : Ermaessigung := ⟨false, false, false⟩

/-- Ein Fall des § 4 (Entwurf der Partei). -/
def mitEntwurf : Ermaessigung := ⟨true, false, false⟩

/-- Die Aufrundung wirkt: 23,70 Euro halbiert sind 11,85 Euro, aufgerundet 11,90 Euro. -/
theorem ermaessigung_rundet_auf : ermaessigterBetrag mitEntwurf 7001 = 1190 := by
  decide

/-- Beispiel: 1 500 Euro mit Entwurf der Partei: 174,30 Euro halbiert sind 87,15, aufgerundet 87,20 Euro. -/
example : gebuehrNachErmaessigung ⟨2023, 5, 1⟩ mitEntwurf 150000 = some 8720 := by decide

/-- Beispiel: vor dem 1. Mai 2023 kein Betrag. -/
example : gebuehrNachErmaessigung ⟨2023, 4, 30⟩ mitEntwurf 150000 = none := by decide

/-- Beispiel: Über der Deckelung wird die (gedeckelte) Gebühr halbiert: 7 888,40 Euro. -/
example : ermaessigterBetrag mitEntwurf 363364000 = 788840 := by decide

/-- Beispiel: 1 500 Euro ohne Fall des § 4: die volle Gebühr. -/
example : ermaessigterBetrag keinFall 150000 = 17430 := by decide

/-- Ausgewiesen (entfaltet die Definition): Eine Ermäßigung trifft nur, wenn einer der drei Fälle vorliegt; ohne Fall bleibt die volle Gebühr. -/
theorem ohne_fall_volle_gebuehr (b : Nat) : ermaessigterBetrag keinFall b = wertgebuehrBetrag b := by
  simp [ermaessigterBetrag, Ermaessigung.trifft, keinFall]

/-- § 4 Z 2 und Z 3 ermäßigen ebenso wie Z 1: 1 500 Euro ergeben 87,20 Euro. -/
example : ermaessigterBetrag ⟨false, true, false⟩ 150000 = 8720 ∧
    ermaessigterBetrag ⟨false, false, true⟩ 150000 = 8720 := by decide

/-! ## Zeitgebühr (§ 26) -/

/-- § 26: „für jede, wenn auch bloß angefangene halbe Stunde“ 12,90 Euro (Anm. 1, ab 1. Mai 2023), in Cent.
Nicht erfasst: die Vervielfachung der Zeitgebühr nach § 28 und der Zuschlag nach § 3 Abs 2. -/
def zeitgebuehrBetrag (minuten : Nat) : Nat := (minuten + 29) / 30 * 1290

/-- Zeitgebühr für eine am Tag `bewirkt` bewirkte Tätigkeit; vor dem 1. Mai 2023 `none`. -/
def zeitgebuehr (bewirkt : Datum) (minuten : Nat) : Option Nat :=
  if geltend bewirkt then some (zeitgebuehrBetrag minuten) else none

/-- Grenzen: 30 Minuten sind eine halbe Stunde, 31 Minuten sind schon zwei angefangene halbe Stunden. -/
theorem zeitgebuehr_grenzen :
    zeitgebuehrBetrag 0 = 0 ∧ zeitgebuehrBetrag 1 = 1290 ∧ zeitgebuehrBetrag 30 = 1290 ∧
    zeitgebuehrBetrag 31 = 2580 ∧ zeitgebuehrBetrag 60 = 2580 ∧ zeitgebuehrBetrag 61 = 3870 := by
  decide

/-- Stichtag beidseitig auch für die Zeitgebühr. -/
example : zeitgebuehr ⟨2023, 4, 30⟩ 61 = none ∧ zeitgebuehr ⟨2023, 5, 1⟩ 61 = some 3870 := by decide

/-- Die Zeitgebühr sinkt nie, wenn die Dauer wächst (für jede Dauer, nicht nur an Beispielen). -/
theorem zeitgebuehr_monoton (a b : Nat) (h : a ≤ b) : zeitgebuehrBetrag a ≤ zeitgebuehrBetrag b := by
  unfold zeitgebuehrBetrag
  exact Nat.mul_le_mul_right _ (Nat.div_le_div_right (by omega))

end AustrianLawLean.NTG.Tarif
