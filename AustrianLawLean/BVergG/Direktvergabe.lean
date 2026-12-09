import AustrianLawLean.BVergG.Schwellenwerte

/-!
# Direktvergabe (§§ 46, 47 BVergG 2018)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. BVergG 2018 § 46 (`NOR40276048`, in Kraft seit
1. März 2026 durch BGBl. I Nr. 8/2026), § 47 (`NOR40276049`). Zum Vergleich die Fassung bis 28. Februar
2026: § 46 (`NOR40206747`). Das Gesetz heißt im RIS „BVergG 2018“.

Zitate (geltende Fassung):
* **§ 46 Abs 2 BVergG 2018:** „Eine Direktvergabe ist ausschließlich zulässig, wenn 1. bei Bauaufträgen
  der geschätzte Auftragswert 200 000 Euro und 2. bei Liefer- und Dienstleistungsaufträgen der
  geschätzte Auftragswert den in § 12 Abs. 1 Z 1 genannten Betrag nicht erreicht.“
* **§ 46 Abs 3 Satz 1 BVergG 2018:** „Die Eignung des erfolgreichen Bieters muss spätestens zum
  Zeitpunkt des Zuschlages vorliegen.“
* **§ 46 Abs 4 BVergG 2018:** „Übersteigt der geschätzte Auftragswert 50 000 Euro, hat sich der
  öffentliche Auftraggeber um die Einholung von zumindest drei Angeboten oder unverbindlichen
  Preisauskünften zu bemühen, sofern dem nicht sachliche Gründe entgegenstehen.“
* **§ 46 Abs 5 Satz 1 BVergG 2018:** „Die bei der Durchführung einer Direktvergabe gegebenenfalls
  eingeholten Angebote oder unverbindlichen Preisauskünfte sowie das Vorgehen gemäß Abs. 4 sind
  entsprechend zu dokumentieren.“
* **§ 47 Abs 2 BVergG 2018:** „Eine Direktvergabe mit vorheriger Bekanntmachung ist ausschließlich
  zulässig, wenn der geschätzte Auftragswert 1. bei Liefer- und Dienstleistungsaufträgen den in § 12
  Abs. 1 Z 1 genannten Betrag und 2. bei Bauaufträgen 2 000 000 Euro nicht erreicht.“
* **§ 47 Abs 3 Satz 1 BVergG 2018:** „Der öffentliche Auftraggeber hat die beabsichtigte Vergabe eines
  Bau-, Liefer- oder Dienstleistungsauftrages mittels einer Direktvergabe mit vorheriger Bekanntmachung
  gemäß § 64 Abs. 1 und 2 bekannt zu machen.“
* **§ 47 Abs 5 Satz 1 BVergG 2018:** „Der öffentliche Auftraggeber hat den Unternehmern, die sich um
  eine Teilnahme am Verfahren zur Direktvergabe mit vorheriger Bekanntmachung beworben oder ein Angebot
  gelegt haben, unverzüglich nach Zuschlagserteilung mitzuteilen, welchem Unternehmer der Zuschlag
  erteilt wurde.“

Zitat (Fassung bis 28. Februar 2026, `NOR40206747`):
* **§ 46 Abs 2 BVergG 2018 alt:** „Eine Direktvergabe ist ausschließlich zulässig, wenn der geschätzte
  Auftragswert 50 000 Euro (Anm. 1) nicht erreicht .“ Die Anmerkung nennt „143 000 Euro“ nach der
  Schwellenwerteverordnung 2018, BGBl. II Nr. 211/2018, der Schwellenwerteverordnung 2023, BGBl. II
  Nr. 34/2023, und der Schwellenwerteverordnung 2025, BGBl. II Nr. 167/2025 (bis 31.3.2026).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zu den Verordnungen:** Die Schwellenwerteverordnung 2025 (BGBl. II Nr. 167/2025) ist im RIS mit
Außerkrafttreten zum 28. Februar 2026 „aufgehoben durch BGBl. I Nr. 8/2026“ verzeichnet. Die
Direktvergabegrenzen stehen seit 1. März 2026 im Gesetz selbst (§ 46 Abs 2, § 47 Abs 2); keine
Verordnung ist dafür im geltenden Text vorgesehen. Die früher oft genannte Grenze von 100 000 Euro
steht im geltenden Text nirgends; Werte kommen hier nur aus dem Gesetzestext und den Anmerkungen zu
§ 12 (siehe `Schwellenwerte`).

## Rechtsprechung

Abfrage `ris.py judikatur "BVergG 2018 §46" --gericht Vwgh` (2 Treffer). Nur was im Wortlaut steht:
* **Ra 2022/04/0131 (VwGH, 12.5.2025, Rechtssatz 2):** „Eine derart substanzielle Abweichung von den
  Ausschreibungsbedingungen - eine Zuschlagserteilung, die überhaupt nicht auf den ursprünglichen
  Ausschreibungsbedingungen beruhte […] - führt vielmehr dazu, dass der tatsächlich erteilte Zuschlag
  nicht als einer anzusehen ist, der auf den ursprünglich bekanntgemachten Bedingungen beruhte. Es wäre
  dies vielmehr als Fall einer Direktvergabe zu qualifizieren und mit den dagegen bestehenden
  Rechtsmitteln zu bekämpfen […]“ Im Modell nicht abgebildet (Rechtsschutz).
* **Ra 2019/03/0128 (VwGH, 26.3.2021, Rechtssatz):** Die Vertraulichkeitsbestimmung (§ 27 Abs 1) komme
  „etwa bei Direktvergaben nicht zur Anwendung kommen (vgl. etwa §§ 46 und 47 BVergG 2018 […])“. Der Rechtssatz
  betrifft die Fassung vor 1. März 2026 (er zitiert § 47 Abs 8 alt); die aufgezählten Vorschriften in
  § 46 Abs 1 und § 47 Abs 1 nennen seit der Neufassung auch § 26 und § 27 (Anwendung des Rechtssatzes
  auf die geltende Fassung ist daher **nicht** gedeckt). Im Modell nicht abgebildet.
* **Ra 2023/04/0060 (VwGH, 6.11.2026, Rechtssatz 2, ECLI:AT:VWGH:2026:RA2023040060.L02):** „Eine Direktvergabe kann ein
  "Vergabeverfahren ohne vorherige Bekanntmachung" sein und deren Rechtswidrigkeit im Rahmen eines Feststellungsbegehren
  nach § 28 Abs. 1 Z 2 WVRG 2020 geltend gemacht werden.“ Die Überschreitung der Schwelle des § 151 Abs. 6 allein
  erfülle diesen Tatbestand nicht, wenn der Auftraggeber ein Verfahren ohne vorherige Bekanntmachung hätte
  durchführen dürfen. Rechtsschutz, im Modell nicht abgebildet.

## Befunde

* **Seit 1. März 2026 gelten andere Grenzen (`neu_gegen_alt`):** Nach der alten Fassung (Anmerkung:
  143 000 Euro für alle Leistungsarten) war eine Direktvergabe unter 143 000 Euro zulässig. Neu liegt
  die Grenze für Bauaufträge bei 200 000 Euro (also Bauaufträge von 143 000 bis 199 999 Euro neu
  direkt vergebbar), für Liefer- und Dienstleistungsaufträge beim Wert der Z 1 des § 12 Abs 1, ab
  1. Jänner 2026 140 000 Euro (also Lieferungen von 140 000 bis 142 999 Euro nicht mehr direkt
  vergebbar). Das ergibt sich aus dem Vergleich der zitierten Texte; die Anmerkungen nennen die
  Werte mit Gültigkeitszeiträumen, die sich überlappen (bis 31.3.2026), das Modell rechnet mit dem
  genannten Betrag.
* **Direktvergabe liegt immer im Unterschwellenbereich (`direktvergabe_nur_unterschwellig`):** Unter der
  Annahme, dass die Z-1-Schwelle nicht über den anderen Schwellen und die Baugrenze von 200 000 Euro
  unter der Bauschwelle liegt, gibt es keine Direktvergabe im Oberschwellenbereich.
* **Die Direktvergabe mit Bekanntmachung reicht weiter (`direkt_implies_mit_bekanntmachung`):** Jede
  Direktvergabe nach § 46 ist auch als Direktvergabe mit vorheriger Bekanntmachung zulässig (§ 47 Abs 2:
  Bau bis 2 000 000 Euro, Lieferung und Dienstleistung gleich).
* **Drei Angebote ab mehr als 50 000 Euro (`drei_angebote_grenze`):** Die Bemühenspflicht des § 46 Abs 4
  besteht erst ab 50 001 Euro und entfällt bei sachlichen Gründen.

**Annahmen:** (1) Beträge in ganzen Euro ohne Umsatzsteuer; der geschätzte Wert ist nach § 13 zu
ermitteln. (2) „Nicht erreicht“ heißt „kleiner als“; die Bauaufträge in Z 1 des Abs 2 verwenden dasselbe
Verb wie Z 2. (3) Die Schwelle der Z 1 des § 12 Abs 1 gilt für alle Liefer- und Dienstleistungsaufträge,
auch für die des Anhangs XVI, wie § 46 Abs 2 Z 2 und § 47 Abs 2 Z 1 es ausdrücken (Verweis auf den
„Betrag“, nicht auf den Auftraggeberkreis).

## Nicht modelliert

* Die Verfahren nach §§ 35 bis 37 (Verhandlungsverfahren ohne Bekanntmachung), die Wahl des Verfahrens
  im Oberschwellenbereich, die Eignung (§ 46 Abs 3), die Dokumentation (§ 46 Abs 5), der Inhalt der
  Bekanntmachung (§ 47 Abs 3 bis 8), die in § 46 Abs 1 und § 47 Abs 1 aufgezählten anwendbaren
  Vorschriften, § 20 (Grundsätze) und der Rechtsschutz.
* Die Anwendung der Regeln auf Sektorenauftraggeber, Konzessionen und andere Vergabegesetze.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BVergG.Direktvergabe

open Schwellenwerte

/-- In welcher Form ein Auftrag direkt vergeben werden darf. „Keine Direktvergabe“ heißt: nicht nach
    §§ 46, 47; welche andere Verfahrensart gilt, regeln §§ 31 ff. -/
inductive Form where
  /-- Direktvergabe nach § 46. -/
  | direktvergabe
  /-- Nur Direktvergabe mit vorheriger Bekanntmachung nach § 47. -/
  | mitBekanntmachung
  /-- Weder § 46 noch § 47: ein anderes Verfahren ist durchzuführen (§§ 31 ff., nicht modelliert). -/
  | keineDirektvergabe
  deriving DecidableEq, Repr

/-- § 46 Abs 2 (Fassung seit 1. März 2026): Direktvergabe ist ausschließlich zulässig, wenn bei Bau-
    aufträgen der Wert unter 200 000 Euro und bei Liefer- und Dienstleistungsaufträgen unter dem Betrag
    der Z 1 des § 12 Abs 1 liegt. -/
def direktvergabeZulaessig (s : Schwellen) (art : Leistung) (wert : Nat) : Bool :=
  match art with
  | .bau => decide (wert < 200000)
  | _ => decide (wert < s.anhangIIILD)

/-- § 47 Abs 2: Direktvergabe mit vorheriger Bekanntmachung ist ausschließlich zulässig, wenn bei
    Liefer- und Dienstleistungsaufträgen der Wert unter dem Betrag der Z 1 des § 12 Abs 1 und bei
    Bauaufträgen unter 2 000 000 Euro liegt. -/
def mitBekanntmachungZulaessig (s : Schwellen) (art : Leistung) (wert : Nat) : Bool :=
  match art with
  | .bau => decide (wert < 2000000)
  | _ => decide (wert < s.anhangIIILD)

/-- Die zulässige Form: zuerst § 46, dann § 47. -/
def form (s : Schwellen) (art : Leistung) (wert : Nat) : Form :=
  if direktvergabeZulaessig s art wert then .direktvergabe
  else if mitBekanntmachungZulaessig s art wert then .mitBekanntmachung
  else .keineDirektvergabe

/-- § 46 Abs 2 in der Fassung bis 28. Februar 2026 (`NOR40206747`): „50 000 Euro (Anm. 1) nicht
    erreicht“, Anmerkung: 143 000 Euro, für alle Leistungsarten. -/
def direktvergabeZulaessigAlt (wert : Nat) : Bool := decide (wert < 143000)

/-- § 46 Abs 4: Bemühen um drei Angebote oder unverbindliche Preisauskünfte, wenn der Wert 50 000 Euro
    übersteigt und keine sachlichen Gründe entgegenstehen. -/
def dreiAngeboteEinholen (wert : Nat) (sachlicheGruendeDagegen : Bool) : Bool :=
  decide (50000 < wert) && !sachlicheGruendeDagegen

/-- Befund: Jede Direktvergabe nach § 46 ist auch nach § 47 zulässig. -/
theorem direkt_implies_mit_bekanntmachung (s : Schwellen) (art : Leistung) (w : Nat)
    (h : direktvergabeZulaessig s art w = true) : mitBekanntmachungZulaessig s art w = true := by
  cases art <;> simp_all [direktvergabeZulaessig, mitBekanntmachungZulaessig] <;> omega

/-- Befund: Die Direktvergabe liegt immer im Unterschwellenbereich, unter den Annahmen, dass die
    Z-1-Schwelle nicht höher ist als die anderen Schwellen und dass 200 000 Euro unter der
    Bauschwelle liegen. -/
theorem direktvergabe_nur_unterschwellig (s : Schwellen) (art : Leistung) (a : Bool) (w : Nat)
    (h1 : s.anhangIIILD ≤ s.uebrigeLD) (h2 : s.anhangIIILD ≤ s.anhangXVI) (h3 : 200000 ≤ s.bau)
    (hd : direktvergabeZulaessig s art w = true) : bereich s art a w = .unter := by
  have hn : ¬ (schwelle s art a ≤ w) := by
    cases art <;> cases a <;> simp [schwelle, direktvergabeZulaessig] at hd ⊢ <;> omega
  simp [bereich, hn]

/-- Beispiel (Nicht-Leerheit von `direktvergabe_nur_unterschwellig`): `schwellen2026` erfüllt die
    Hypothesen (140 000 ≤ 216 000, 140 000 ≤ 750 000, 200 000 ≤ 5 404 000), und die Folgerung tritt ein. -/
example :
    schwellen2026.anhangIIILD ≤ schwellen2026.uebrigeLD ∧
    schwellen2026.anhangIIILD ≤ schwellen2026.anhangXVI ∧ 200000 ≤ schwellen2026.bau ∧
    direktvergabeZulaessig schwellen2026 .lieferung 100000 = true ∧
    bereich schwellen2026 .lieferung true 100000 = .unter := by
  decide

/-- Befund (Vergleich zweier Fassungen): Bauaufträge von 143 000 bis 199 999 Euro sind seit 1. März
    2026 direkt vergebbar (vorher nicht); Lieferaufträge von 140 000 bis 142 999 Euro nicht mehr
    (vorher schon); darunter und darüber ändert sich nichts. -/
theorem neu_gegen_alt :
    (direktvergabeZulaessigAlt 150000 = false ∧ direktvergabeZulaessig schwellen2026 .bau 150000 = true) ∧
    (direktvergabeZulaessigAlt 141000 = true ∧
      direktvergabeZulaessig schwellen2026 .lieferung 141000 = false) ∧
    (direktvergabeZulaessigAlt 100000 = true ∧ direktvergabeZulaessig schwellen2026 .lieferung 100000 = true) ∧
    (direktvergabeZulaessigAlt 250000 = false ∧ direktvergabeZulaessig schwellen2026 .bau 250000 = false) := by
  decide

/-- Befund: Die Bemühenspflicht des § 46 Abs 4 beginnt oberhalb von 50 000 Euro. -/
theorem drei_angebote_grenze :
    dreiAngeboteEinholen 50000 false = false ∧ dreiAngeboteEinholen 50001 false = true ∧
    dreiAngeboteEinholen 60000 true = false := by
  decide

/-- Beispiele (Nicht-Leerheit): jede Form der Direktvergabe. Bau: 180 000 Euro direkt, 1 500 000 Euro
    nur mit Bekanntmachung, 2 000 000 Euro keine Direktvergabe. Lieferung: 139 999 Euro direkt, 140 000
    Euro keine. -/
example :
    form schwellen2026 .bau 180000 = .direktvergabe ∧
    form schwellen2026 .bau 1500000 = .mitBekanntmachung ∧
    form schwellen2026 .bau 2000000 = .keineDirektvergabe ∧
    form schwellen2026 .lieferung 139999 = .direktvergabe ∧
    form schwellen2026 .lieferung 140000 = .keineDirektvergabe ∧
    form schwellen2026 .dienstleistungAnhangXVI 140000 = .keineDirektvergabe := by
  decide

end AustrianLawLean.BVergG.Direktvergabe
