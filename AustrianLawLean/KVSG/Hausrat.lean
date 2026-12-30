import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Vollendung

/-!
# Kriegs- und Verfolgungssachschädengesetz: Hausratsentschädigung (§ 5 Abs 1 bis 5) und Anmeldung (§ 13 Abs 1)

Keine Rechtsauskunft. Siehe README.

Fassung: § 5 (`NOR12005709`), § 13 (`NOR12005717`); Gesetzesnummer `10000306` (StF BGBl. Nr. 127/1958, Änderungen BGBl. Nr. 99/1959 und 305/1959),
geltende Fassung am 30. Dezember 2026 (RIS, ‚seit 5. Juli 1958‘). § 13 Abs 1 (Anmeldefrist 31. Dezember 1960) in der Fassung des BGBl. Nr. 305/1959.
Der Gesamttext nennt keinen Tag des Inkrafttretens; der Tag des Inkrafttretens ist darum eine Eingabe (`inkraft`), im Beispiel der
5. Juli 1958 nach der RIS-Angabe (Lesart, nicht aus dem Gesetz). Die Vorfassung ist nicht gelesen.

**Was gerechnet wird.** § 5 Abs 1 bis 5 für eine Person: die Einkommensgrenzen (1955) von 48.000 S und 72.000 S, je Kind 3.000 S
mehr (Abs 5); der Bruchteil der Höchstpunkteanzahl (ein Viertel bzw. ein Drittel, Abs 1); die Ausnahme bei 70 Lebensjahren oder
einem Einkommen bis 15.000 S (Abs 4); die Einkommensvoraussetzungen bei einem Geschädigten, der vor oder nach dem Ende des Jahres 1955 starb (Abs 3).
Dazu § 13 Abs 1: Der Anspruch erlischt, wenn er nicht bis 31. Dezember 1960 bei der Finanzlandesdirektion angemeldet wird.

**Was nicht gerechnet wird.** Die Punkteanzahl (Anlage: Punkte je Gegenstand und die Höchstpunkteanzahl je Haushalt) ist eine Eingabe
(`punkte`, `hoechst`); die Bemessung der Entschädigung nach der Anlage ist nicht modelliert. Die Zahl der Kinder (`kinder`) ist eine
Eingabe, ebenso das Einkommen 1955 nach § 6 Abs 1 (siehe Annahmen). Nicht modelliert sind § 2 (Berechtigte nach dem Tod), § 3 (Ausschluss
bei unrichtigen Angaben), § 4 (Verzicht und Anrechnung von Zuwendungen, Abs 5: nur über 1.000 S), § 7 (Zerstörung), § 8 (Hausratsdarlehen),
§ 14 (Inhalt der Anmeldung).

**Zählweise (Annahmen).** (1) Das Alter „bei Inkrafttreten … das 70. Lebensjahr vollendet“ (Abs 4) prüft `Vollendung.einig`:
Wer nach beiden Lesarten (Ablauf des Vortages, am Geburtstag) gleich zählt, bekommt ein Ja oder Nein, sonst `offen`.
(2) Die Einkommensgrenzen sind Schillingbeträge in ganzen Schilling (der Text kennt keine Groschen). (3) Die Bruchteile werden
ganzzahlig mit Kreuzmultiplikation gerechnet: „wenigstens ein Viertel“ heißt `4 · Punkte ≥ Höchstpunkte`, ein Drittel `3 · Punkte ≥
Höchstpunkte`. (4) Die Einkommensgrenzen der Abs 1, 2 und 4 steigen je Kind (Abs 5) gleichermaßen. (5) Das Einkommen 1955 ist das
Ergebnis der Zusammenrechnung nach § 6 Abs 1 (Einkommensteuerrecht 1955, Verlustvorträge wieder zugerechnet, Einkünfte von Ehegatten
im gemeinsamen Haushalt und von Lebensgefährten zusammengerechnet); die Funktionen nehmen es als Eingabe. (6) Punkte über null setzen den
Verlust eines Gegenstandes voraus (Abs 1: Wegnahme, Verlust oder Zerstörung); ohne Punkte gibt es über Abs 4 keine Entschädigung (Lesart).
(7) ‚angemeldet bis 31. Dezember 1960‘ (§ 13 Abs 1) ist ein Tag, der mit dem Eingang bei der Finanzlandesdirektion zählt.
(8) Die Anmeldung ging bei der örtlich zuständigen Finanzlandesdirektion ein (§ 13 Abs 1: Amtsbereich, in dem sich die Sache befand).

## Rechtsprechung

Abgefragt am 30. Dezember 2026: die Norm § 5 bei VfGH, VwGH und Justiz (kein Treffer) und beim VfGH das Suchwort
‚Verfolgungssachschäden‘. Bekannt sind: VfGH B206/61 (12. Dezember 1961, Sammlungsnummer 4100) betrifft § 9 Abs 1 und
nicht § 5; VfGH B144/65 (13. Oktober 1965, Sammlungsnummer 5097) betrifft Gutachten der Bundesentschädigungskommission; VfGH B287/65
(28. Februar 1966, Sammlungsnummer 5216) betrifft den Härteausgleich nach § 13 Abs 3. Die Abfragen nach der Norm § 13 (VfGH, VwGH, Justiz) ergaben keinen Treffer. Keiner davon wird in diesem Modul als
Rechtssatz verwendet.

## Spannungen

Keine.

## Geltungsbeginn

Die Funktionen rechnen mit dem Inkrafttreten (`inkraft`) nur für Abs 4 (Alter bei Inkrafttreten) und Abs 5 (Kinder bei Inkrafttreten,
hier als Zahl eingegeben). Die Einkommensgrenzen des Jahres 1955 gelten unabhängig davon. Die Anmeldefrist des § 13 Abs 1 gilt in der
Fassung des Gesamttextes; eine Vorfassung ist nicht gelesen.

## Befunde

* **Ohne rechtzeitige Anmeldung kein Anspruch.** Nach § 13 Abs 1 erlöschen die Ansprüche nach § 5 und § 9, wenn sie nicht bis
  31. Dezember 1960 angemeldet sind. `anspruchAngemeldet` gibt darum `nein`, wenn keine Anmeldung vorliegt oder sie zu spät kam, auch
  bei sonst voller Berechtigung (`beispiel_kvsg_anmeldung`).
* **Eine Ausnahme hebt die Obergrenze nicht auf.** Wer 1955 mehr als 72.000 S (plus 3.000 S je Kind) verdiente, bekommt keine
  Entschädigung, auch nicht über Abs 4 (`ausnahme_hebt_obergrenze_nicht`).
* **Die Kinder verschieben die Grenze, nicht die Punkte.** Mit einem Kind gilt für 75.000 S der Drittel-Maßstab, ohne Kind nicht mehr
  (`beispiel_kinder_grenze`).
* **Die Altersausnahme braucht einen Verlust.** Abs 4 erlässt nur den Bruchteil; ohne Punkte bleibt es bei `nein`
  (`beispiel_ausnahme_einkommen`).
* **Der Tod vor oder nach 1955 entscheidet, wessen Einkommen zählt.** Starb der Geschädigte vor dem Ende des Jahres 1955, zählt nur die
  Person des sonst Anspruchsberechtigten; danach müssen beide die Grenzen einhalten (`einkommenNachAbs3`).

## Annahmen

* Die Punkte und die Höchstpunkte sind Eingaben. Die Anlage gibt sie für den einzelnen Gegenstand und den Haushalt vor; das Modell
  prüft nur, ob der Bruchteil erreicht ist. Höchstpunkte `0` sind eine unmögliche Eingabe und geben `offen`.
* Das Einkommen 1955 ist die Summe nach § 6 Abs 1 (Kopf (5)); das Modell rechnet keine Einkünfte zusammen.
* `kinder` zählt nur die Kinder, die dem Geschädigten gegenüber unterhaltsberechtigt sind (§ 5 Abs 5); die Eingabe ist diese Zahl.
* Abs 3 betrifft nur die ‚hinsichtlich der Einkommenshöhe angegebenen Voraussetzungen‘ der Abs 1 und 2. Die Punkte (Abs 1) und die
  Ausnahme des Abs 4 sind davon nicht berührt; `einkommenNachAbs3` nimmt darum nur, ob das Einkommen der jeweiligen Person die
  Voraussetzung erfüllt.

## Nicht modelliert

* § 1: Die Personen, Kriegs- und Verfolgungszeiträume (1. September 1939 bis 11. September 1945; 6. März 1933 bis 8. Mai 1945) sind
  Tatbestandsvoraussetzungen des Anspruchs, nicht Gegenstand dieser Funktionen.
* § 2 bis § 4 und § 6 bis § 8, § 14: Berechtigte, Ausschluss, Verzicht, Anrechnung, Einkommensberechnung, Darlehensabdeckung und Inhalt der Anmeldung.
* § 9 bis § 12: Entschädigung für Gegenstände zur Berufsausübung (Abschnitt III) und Härteregelung.
* § 13 Abs 3 und 4: Härteausgleich bis 31. Dezember 1960 und Formblätter.
* § 15 bis § 19: Verfahren vor der Bundesentschädigungskommission. § 16 Abs 1 setzt für Personen ab 70 Jahren oder mit Einkünften bis
  9.000 S den 31. Dezember 1959 als Anfangstermin der sechsmonatigen Frist des § 15 Abs 2 fest, für die übrigen eine Verordnung;
  diese Fristen sind nicht gerechnet.
* § 20 (Personal und Mittel des Finanzministeriums) und § 21 (Vollziehung durch das Finanz- und Justizministerium): keine Rechtsfolge für Berechtigte.
* Anlage (Punkteanzahl und Höchstpunkteanzahl): Eingaben.

## Stellen ohne eigene Rechnung

@nicht-modelliert p13/abs3: Härteausgleich nach § 11, der nicht modelliert ist
@nicht-modelliert p13/abs4: Formvorschrift für die Anmeldung, der Inhalt wird nicht geprüft

-/

-- Modultabelle: § 5 Abs 1 bis 5 und § 13 Abs 1 Kriegs- und Verfolgungssachschädengesetz (Hausratsentschädigung, Einkommensgrenzen 1955, Anmeldung bis 1960) | `beispiel_kvsg_anmeldung`, `beispiel_kinder_grenze`, `ausnahme_hebt_obergrenze_nicht`, `einkommenNachAbs3`

namespace AustrianLawLean.KVSG.Hausrat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 5 Abs 2 und Abs 5: Über dieser Einkommensgrenze (in Schilling, 1955) wird keine Entschädigung gewährt; sie steigt um 3.000 S je Kind.

@key p5/abs2 -/
def obergrenze (kinder : Nat) : Nat := 72000 + 3000 * kinder

/-- § 5 Abs 1 erster Teil: Bis zu diesem Einkommen (48.000 S, plus 3.000 S je Kind) reicht ein Viertel der Höchstpunkteanzahl. -/
def untergrenze (kinder : Nat) : Nat := 48000 + 3000 * kinder

/-- § 5 Abs 4 zweiter Fall: Bis zu diesem Einkommen (15.000 S, plus 3.000 S je Kind) ist eine Entschädigung auch ohne den Bruchteil zu gewähren.

@key p5/abs5 -/
def ausnahmeEinkommen (kinder : Nat) : Nat := 15000 + 3000 * kinder

/-- § 5 Abs 1: Der Nenner des Bruchteils der Höchstpunkteanzahl nach dem Einkommen 1955 (`4` bis 48.000 S, `3` bis zur Obergrenze,
sonst `none`). Stelle: § 5 Abs 1 und Abs 2.

@key p5/abs1 -/
def nenner (einkommen kinder : Nat) : Option Nat :=
  if untergrenze kinder < einkommen then (if einkommen ≤ obergrenze kinder then some 3 else none)
  else some 4

/-- § 5 Abs 4 erster Fall: Die Vollendung des 70. Lebensjahres bei Inkrafttreten, nach beiden Lesarten (Kopf (1)). Eingaben:
Geburt und Inkrafttreten. Stelle: § 5 Abs 4. -/
def alterAmInkrafttreten (geburt inkraft : Datum) : Wertung :=
  Vollendung.einig (fun l => Datum.le (Vollendung.tag l geburt 70) inkraft)

/-- § 5 Abs 1 bis 4 für eine Person. `einkommen` ist das Einkommen 1955 nach § 6 Abs 1, `kinder` die unterhaltsberechtigten Kinder bei
Inkrafttreten, `punkte` und `hoechst` die Punkteanzahl und die Höchstpunkteanzahl (Anlage, Eingaben), `alter` die Lage des Alters nach Abs 4.
Ergebnis: `ja`, wenn die Voraussetzungen des § 5 erfüllt sind (§§ 1, 3 und 4 sind nicht geprüft), sonst `nein`; `offen` bei unmöglichen Höchstpunkten oder einem
offenen Alter ohne Einkommensausnahme. Abs 2 wirkt zuerst: Über der Obergrenze ist es `nein`, auch mit Abs 4. Die Altersausnahme gilt nur,
wenn ein Verlust mit Punkten vorliegt (Kopf (6)). Stelle: § 5 Abs 1, 2, 4 und 5.

@key p5/abs4 -/
def einzelpruefung (einkommen kinder punkte hoechst : Nat) (alter : Wertung) : Wertung :=
  if obergrenze kinder < einkommen then .nein
  else if hoechst = 0 then .offen
  else
    let bruchteil : Wertung :=
      match nenner einkommen kinder with
      | some n => Wertung.ofBool (decide (hoechst ≤ n * punkte))
      | none => .nein
    let ausnahme :=
      Wertung.und (Wertung.ofBool (decide (0 < punkte)))
        (Wertung.oder alter (Wertung.ofBool (decide (einkommen ≤ ausnahmeEinkommen kinder))))
    Wertung.oder bruchteil ausnahme

/-- § 5 Abs 3: Wessen Einkommen die Voraussetzungen der Abs 1 und 2 erfüllen muss. `geschaedigter` und `berechtigter` sagen je Person
nur, ob das Einkommen 1955 sie erfüllt. Ist der Geschädigte vor dem Ende des Jahres 1955 verstorben, zählt die Person des sonst
Anspruchsberechtigten; ist er nach 1955 verstorben, müssen beide sie erfüllen; sonst zählt der Geschädigte. Beides zugleich ist
unmöglich: `offen`. Stelle: § 5 Abs 3.

@key p5/abs3 -/
def einkommenNachAbs3 (vorEnde1955 nach1955 : Bool) (geschaedigter berechtigter : Wertung) : Wertung :=
  if vorEnde1955 && nach1955 then .offen
  else if vorEnde1955 then berechtigter
  else if nach1955 then Wertung.und geschaedigter berechtigter
  else geschaedigter

/-- § 13 Abs 1: Ein Anspruch nach § 5 erlischt, wenn er nicht bis 31. Dezember 1960 bei der Finanzlandesdirektion angemeldet wird.
`angemeldetAm` ist der Tag des Eingangs einer Anmeldung nach Abs 1 oder einer nach Abs 2 gleichgestellten Anmeldung auf dem
Formblatt für Besatzungsschäden; ob Abs 2 sie gleichstellt, sagt `giltAlsAnmeldung`. `none`: keine solche Anmeldung. Stelle: § 13 Abs 1.

@key p13/abs1 -/
def rechtzeitigAngemeldet (angemeldetAm : Option Datum) : Wertung :=
  match angemeldetAm with
  | none => .nein
  | some d => if Datum.le d ⟨1960, 12, 31⟩ then .ja else .nein

/-- § 13 Abs 2: Gilt eine frühere Anmeldung auf dem Formblatt für Besatzungsschäden als Anmeldung? Sie muss nach dem 1. April 1954 und vor
dem Inkrafttreten (`inkraft`) eingebracht worden sein, auf diesem Formblatt (`formblatt`), bei der zuständigen Finanzlandesdirektion oder
beim Amt der Landesregierung (`zustaendig`), und sich auf Hausrat oder Berufsgegenstände beziehen, für die ein Anspruch besteht
(`betrifftAnspruch`).

@key p13/abs2 -/
def giltAlsAnmeldung (eingebracht inkraft : Datum) (formblatt zustaendig betrifftAnspruch : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (Datum.lt ⟨1954, 4, 1⟩ eingebracht && Datum.lt eingebracht inkraft))
    (Wertung.und formblatt (Wertung.und zustaendig betrifftAnspruch))

/-- Beispiel: Ein Antrag auf dem Formblatt vom 2. April 1954 zählt, einer vom 1. April 1954 oder vom Tag des Inkrafttretens nicht. -/
example : giltAlsAnmeldung ⟨1954, 4, 2⟩ ⟨1958, 7, 5⟩ .ja .ja .ja = .ja ∧ giltAlsAnmeldung ⟨1954, 4, 1⟩ ⟨1958, 7, 5⟩ .ja .ja .ja = .nein ∧
    giltAlsAnmeldung ⟨1958, 7, 5⟩ ⟨1958, 7, 5⟩ .ja .ja .ja = .nein ∧ giltAlsAnmeldung ⟨1955, 1, 1⟩ ⟨1958, 7, 5⟩ .nein .ja .ja = .nein ∧
    giltAlsAnmeldung ⟨1955, 1, 1⟩ ⟨1958, 7, 5⟩ .ja .nein .ja = .nein ∧ giltAlsAnmeldung ⟨1955, 1, 1⟩ ⟨1958, 7, 5⟩ .ja .ja .nein = .nein ∧
    giltAlsAnmeldung ⟨1955, 1, 1⟩ ⟨1958, 7, 5⟩ .offen .ja .ja = .offen := by
  decide +kernel

/-- § 13 Abs 1 zusammen mit der Entschädigung nach § 5: Eine Anmeldung zu spät oder gar nicht ergibt `nein`, sonst die Einzelprüfung. -/
def anspruchAngemeldet (angemeldetAm : Option Datum) (einzel : Wertung) : Wertung :=
  Wertung.und (rechtzeitigAngemeldet angemeldetAm) einzel

/-! ## Beispiele und Sätze -/

/-- Beispiel: Bei 48.000 S reicht ein Viertel (`4 · 25 = 100`), bei 48.001 S gilt das Drittel (`3 · 25 = 75 < 100`, also `nein`).
Bei 34 Punkten reicht das Drittel (`102 ≥ 100`). Über 72.000 S gibt es nichts. -/
theorem beispiel_bruchteil_grenze :
    einzelpruefung 48000 0 25 100 .nein = .ja ∧
      einzelpruefung 48001 0 25 100 .nein = .nein ∧
      einzelpruefung 48001 0 34 100 .nein = .ja ∧
      einzelpruefung 72001 0 100 100 .nein = .nein := by
  decide +kernel

/-- Beispiel: Ein Kind verschiebt die Grenzen um 3.000 S. Bei 75.000 S und 34 Punkten reicht mit einem Kind das Drittel (`ja`),
ohne Kind ist 75.000 S über der Obergrenze (`nein`). -/
theorem beispiel_kinder_grenze :
    einzelpruefung 75000 1 34 100 .nein = .ja ∧
      einzelpruefung 75000 0 34 100 .nein = .nein := by
  decide +kernel

/-- Beispiel: Ein Einkommen bis 15.000 S (ohne Kinder) gibt die Entschädigung auch ohne Bruchteil, aber nur bei Punkten über null
(Abs 4 setzt einen Verlust voraus). Ohne Punkte oder über 15.000 S: `nein`. -/
theorem beispiel_ausnahme_einkommen :
    einzelpruefung 15000 0 5 100 .nein = .ja ∧
      einzelpruefung 15000 0 0 100 .nein = .nein ∧
      einzelpruefung 15001 0 5 100 .nein = .nein := by
  decide +kernel

/-- Beispiel zur Anmeldung: Mit einer Anmeldung am 1. März 1959 und 51.000 S bei einem Kind und 34 Punkten ist der Anspruch gegeben. Am 1. März 1961 angemeldet ist er erloschen (`nein`), keine Anmeldung ebenfalls. -/
theorem beispiel_kvsg_anmeldung :
    anspruchAngemeldet (some ⟨1959, 3, 1⟩) (einzelpruefung 51000 1 34 100 .nein) = .ja ∧
      anspruchAngemeldet (some ⟨1961, 3, 1⟩) (einzelpruefung 51000 1 34 100 .nein) = .nein ∧
      anspruchAngemeldet none (einzelpruefung 51000 1 34 100 .nein) = .nein := by
  decide +kernel

/-- Die Ausnahme des Abs 4 hebt die Obergrenze des Abs 2 nicht auf: Über der Grenze ist es `nein`, gleich ob die Person 70 Jahre alt
ist oder nicht. Der Satz gilt für jede Eingabe des Alters. -/
theorem ausnahme_hebt_obergrenze_nicht (einkommen kinder punkte hoechst : Nat) (alter : Wertung)
    (h : obergrenze kinder < einkommen) :
    einzelpruefung einkommen kinder punkte hoechst alter = .nein := by
  unfold einzelpruefung
  simp [h]

/-- Beispiel: Starb der Geschädigte vor dem Ende des Jahres 1955, zählt allein die Person des sonst Anspruchsberechtigten: `ja`,
auch wenn der Geschädigte selbst über der Grenze lag. Starb er nach 1955, müssen beide erfüllen: `nein`. -/
theorem beispiel_abs3_tod_vor_nach_1955 :
    einkommenNachAbs3 true false .nein .ja = .ja ∧
      einkommenNachAbs3 false true .nein .ja = .nein := by
  decide +kernel

/-- Am 31. Dezember 1960 ist die Anmeldung rechtzeitig, am 1. Jänner 1961 nicht; genau 72.000 S liegen noch unter der Grenze. -/
example : rechtzeitigAngemeldet (some ⟨1960, 12, 31⟩) = .ja ∧ rechtzeitigAngemeldet (some ⟨1961, 1, 1⟩) = .nein ∧
    einzelpruefung 72000 0 34 100 .nein = .ja := by
  decide +kernel

/-- Alterssatz (Abs 4): Geboren am 5. Juli 1888 hat die Person am 5. Juli 1958 (Inkrafttreten) das 70. Lebensjahr vollendet: `ja` nach
beiden Lesarten. Geboren am 7. Juli 1888 ist sie nach beiden Lesarten noch nicht 70: `nein`. Geboren am 6. Juli 1888 ist es nach der
Lesart ‚mit Ablauf des Vortages‘ vollendet, nach der Lesart ‚am Geburtstag‘ nicht: `offen`. -/
example : alterAmInkrafttreten ⟨1888, 7, 5⟩ ⟨1958, 7, 5⟩ = .ja ∧ alterAmInkrafttreten ⟨1888, 7, 7⟩ ⟨1958, 7, 5⟩ = .nein ∧
    alterAmInkrafttreten ⟨1888, 7, 6⟩ ⟨1958, 7, 5⟩ = .offen := by
  decide +kernel

end AustrianLawLean.KVSG.Hausrat
