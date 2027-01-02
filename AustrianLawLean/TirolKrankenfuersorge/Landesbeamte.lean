import AustrianLawLean.TirolKrankenfuersorge.Gemeinsam
import AustrianLawLean.Grundlagen.Datum

/-!
# Landesbeamten-Krankenfürsorgeordnung (Tirol, Gesetzesnummer 20001063): Kostenersatz

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Landesbeamten-Krankenfürsorgeordnung (Gesetzesnummer `20001063`), Abruf für den 2. Jänner 2027:
§ 3 (`LTI40055153`), § 3a (`LTI40055154`), § 8 (`LTI40055159`), § 9 (`LTI40055160`), § 12 (`LTI40055163`), § 14 (`LTI40055165`). Die Verordnung ist eine Verordnung der Verwaltungskommission
der Kranken- und Unfallfürsorge der Landesbeamten auf Grund des Beamten- und Lehrer-Kranken- und Unfallfürsorgegesetzes 1998 (BLKUFG 1998).
Das Bundesgesetz ist nicht gelesen.

Zitate (Wortlaut unverändert; die Prüfung gegen den RIS-Text liegt bei):
* § 3 Abs 1 Satz 1: „Er beträgt, sofern für die einzelnen Arten von Leistungen in der Anlage eine Höchstgrenze festgelegt und in dieser Verordnung nichts anderes bestimmt ist, 95 v. H. der nachgewiesenen Kosten, höchstens jedoch 95 v. H. des Tarifbetrages.“
* § 3 Abs 3: „Die Verwaltungskommission erstattet monatlich einen Anteil von 4 Euro pro bezahlter Rezeptgebühr an den Anspruchsberechtigten zurück.“
* § 3 Abs 7: „Die Höhe des Kostenersatzes für ärztliche Hilfe, soweit diese nicht tagesklinisch oder stationär erbracht wird und für Zahnhilfe, Zahnersatz und Kieferregulierungen, beträgt 100 v. H. der nachgewiesenen Kosten, höchstens jedoch 100 v. H. des Tarifbetrages.“
* § 8 Abs 6 Satz 1: „Bei Verlust des Heilbehelfes innerhalb der Mindestgebrauchsdauer wird für die Neuanschaffung ein einmaliger Kostenersatz in der Höhe von 95 v. H. des Rechnungsbetrages, höchstens jedoch 50 v. H. des Tarifes, gewährt.“
* § 9 Abs 2 Satz 1: „Bei optischen Sehbehelfen wird Kostenersatz für den ersten Sehbehelf in Höhe von 100 v. H. des Tarifes geleistet.“
* § 12 Abs 2 Satz 1: „Fahrtkosten werden für notwendige Fahrten zur/von der nächstgelegenen geeigneten Behandlungsstelle ersetzt, wenn die Entfernung mehr als 20 Kilometer in eine Fahrtrichtung beträgt.“

## Geltungsbeginn

Die Verordnung gilt seit ihrer Kundmachung (§ 16 Abs 1), die Fassung in der Abfrage seit 14. Juli 2026. Sie ersetzt die Krankenfürsorgeordnung
vom 21. Jänner 2026 (VBl. Nr. 9/2026), deren Wortlaut nicht gelesen ist. Nur `kostenersatzAm` prüft den Stichtag (vor dem 14. Juli 2026 `offen`); die übrigen Funktionen kennen kein Datum (offener Punkt wie bei der Landeslehrer-Datei).

## Rechtsprechung

Abfrage unter dem Gesetzestitel (VwGH, LVwG, VfGH): kein Rechtssatz gefunden (Stand 2. Jänner 2027); Entscheidungstexte und Einzelbestimmungen nicht abgefragt.

## Befunde

* Der Grundsatz ist 95 v.H. (§ 3 Abs 1), die ärztliche Hilfe einschließlich Zahnhilfe, Zahnersatz und Kieferregulierung 100 v.H. (§ 3 Abs 7). Gegenüber der Landeslehrer-Verordnung sind der Grundsatz (95 statt 90 v.H.), die ärztliche Hilfe (100 statt 95 v.H.), der erste Sehbehelf (100 statt 90 v.H.) und die Rückerstattung je Rezeptgebühr (4 statt 2 Euro) höher; Leistungen der Liste, Dienstunfall, Transport und Kieferregulierung sind in beiden Verordnungen 100 v.H.
* Der Ersatz ist „höchstens“ der Satz am Tarif: bei Kosten über dem Tarif gilt der Tarif, nicht die Rechnung.
* Die Liste des § 3 Abs 8 ist eine andere als in der Landeslehrer-Verordnung: hier lit a Laborleistungen, lit b Physio-, Ergo- und Logopädie,
  lit c Psychotherapie und klinisch-psychologische Behandlung; dort zusätzlich Zahnbehandlung und Kieferregulierung (lit c, d); Ergo-, Logo- und Psychotherapie stehen in beiden Listen. Ob eine Leistung zur Liste gehört, ist Eingabe.

## Annahmen

* Beträge in Cent; `nichtGanzCent`, wenn der Satz keinen ganzen Cent ergibt (kein Rundungsgebot im Text).
* Eine Höchstgrenze ist für jede Leistung vorausgesetzt; fehlt sie, legt die Verwaltungskommission den Betrag fest (§ 3 Abs 1 Schlussteil), nicht gerechnet.
* Tatsachen (stationär, Festlegung der Verwaltungskommission, Abs 8 Liste, Dienstunfall) sind Eingaben, nicht erfunden. Eine offene Festlegung ergibt `offen`.
* § 8 Abs 2 nennt ‚Abs. 1 Z 9 und 13‘; in der Tabelle sind die Sehbehelfe die Zeilen 9 und 14, und so liest das Modell den Verweis.
* Die Rezeptgebühr ist Eingabe: der Wortlaut nennt 7,55 Euro, sie wird ab 1. Jänner jedes Jahres mit der Aufwertungszahl vervielfacht.

## Nicht modelliert

* @nicht-modelliert p3/abs4: Heilmittel im Ausland (Apothekenverkaufspreis, Rezeptgebühr, Rückerstattung); eigener Rechenweg.
* @nicht-modelliert p3/abs5: Differenzbetrag als Kostenanteil; folgt aus Abs 1 und 7.
* @nicht-modelliert p3/abs6: Kostenanteil für Heilbehelfe (10 v.H. des Kassenpreises) und Mindestkostenanteil; nicht gelesen.
* @nicht-modelliert p3/abs10: Umsatzsteuer und Vorsteuerausgleichszuschlag nach BGBl. Nr. 746/1996; Bundesgesetz nicht gelesen.
* @nicht-modelliert p3/abs11: Kostennachweis; Form ist Eingabe.
* @nicht-modelliert p3a/abs1: Angehörige mit eigener Krankenversicherung oder Anspruch nach einer Krankenfürsorgeeinrichtung bekommen nur die Sonderklasse; die Funktionen dieses Moduls gelten für sie nicht. Die Eingabe muss das ausschließen.
* @nicht-modelliert p3a/abs2: Kieferregulierung und Sehbehelfe für Kinder bis 18 Jahre aus Angehörigen-Sicht; nicht gerechnet.
* @nicht-modelliert p8/abs3: Heilbehelfe ohne Mindestgebrauchsdauer; Abnutzung ist Eingabe.
* @nicht-modelliert p8/abs4: Leihweise überlassene Heilbehelfe; Ausnahme nicht gerechnet.
* @nicht-modelliert p8/abs5: Miete von Heilbehelfen zu 100 v.H. (ohne Sehbehelfe); eigene Zeile später.
* @nicht-modelliert p8/abs8: Rückgabe wiederverwendbarer Heilbehelfe; Pflicht ohne Rechenwert.
* @nicht-modelliert p8/abs9: Höchsttarif (100 v.H. des Gehalts eines Landesbeamten der Dienstklasse V, Stufe 2); das Gehalt ist nicht gelesen.
* @nicht-modelliert p9/abs1: Wahl zwischen Brille und Kontaktlinsen (Satz 1) und Sehbehelf-Arten nach Abs 2 lit a; Eingabe, nicht gerechnet.
* @nicht-modelliert p9/abs3: Lichtschutz bei den Erkrankungen der Liste lit a bis k; der Tatbestand ist Eingabe.
* @nicht-modelliert p14/abs3: Höhe des Ersatzes für Sonderleistungen; Entgelte sind Eingaben.
* Nicht gerechnet: § 8 Abs 6 Satz 2 (Instandsetzung; Gesamtgrenze 50 v.H. des Tarifes über mehrere Reparaturen, „einmalig“) und Satz 3 (medizinisch oder sozial begründete Fälle bis 90 v.H. des Tarifes); § 8 Abs 1 Vorbehalt „§ 43 Abs 3 BLKUFG 1998“ und Sehstärkebedingung der Zeile 14 (Sehbehelfe, 0,5 Dioptrien).
* Nicht gerechnet: das Absehen von der Rezeptgebühr (§ 3 Abs 2 letzter Satz); § 4 (Leistungen in anderen Ländern und im Ausland, 100 v.H. in mehreren Fällen); § 5 (außerordentliche Unterstützung); § 11 (Anstaltspflege, 100 v.H. der Gebührenklasse); § 14 Abs 5 Satz 2 (ärztlich verordnete Kuranwendungen).
* Voraussetzungen, die die Funktionen dieses Moduls nicht prüfen (der Aufrufer muss sie ausschließen): Leistung durch Arzt oder Berechtigte (§ 2 Abs 1); kein Ersatz bei Behandlung durch sich selbst oder Angehörige (§ 6 Abs 2); Heilmittel außerhalb des Erstattungskodex nur mit Bewilligung und kein Ersatz für Gratisimpfungen (§ 7 Abs 3 und 5).
* Die Tiroler Aufwertungszahl-Verordnungen (20000729, 20000812) ergehen nach dem Tiroler Teilhabegesetz und betreffen die Rezeptgebühr nicht.
* § 13: allgemeine Vorsorgeuntersuchung (einmal jährlich) und behördlich angeordnete Seuchenmaßnahmen mit 100 v.H. der Tarife; für sie gelten die Sätze der Funktionen dieses Moduls nicht.

-/

-- Modultabelle: §§ 3, 8, 9, 12, 14 Landesbeamten-Krankenfürsorgeordnung (Tirol, 20001063): Kostenersatz in Prozent, Rezeptgebühr, Sehbehelfe, Kur, Fahrtkosten | `beamte_abs1_deckel_tarif`, `zweiter_sehbehelf_beispiel`, `beamte_kur_zweiter_im_jahr_nein`

namespace AustrianLawLean.TirolKrankenfuersorge.Landesbeamte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.TirolKrankenfuersorge.Gemeinsam

/-- Grundsatz nach § 3 Abs 1 Satz 1 (v.H.). -/
def grundProzent : Nat := 95

/-- Ärztliche Hilfe einschließlich Zahnhilfe nach § 3 Abs 7 (v.H.). -/
def aerztlichProzent : Nat := 100

/-- Erster Sehbehelf nach § 9 Abs 2 (v.H. des Tarifes). -/
def sehbehelfErsterProzent : Nat := 100

/-- Heilbehelf bei Verlust oder Beschädigung nach § 8 Abs 6 (v.H. des Rechnungsbetrages; Grenze 50 v.H. des Tarifes). -/
def verlustProzent : Nat := 95

/-- Rückerstattung nach § 3 Abs 3 je bezahlter Rezeptgebühr in Cent (4 Euro). -/
def rueckerstattungJeZahlung : Nat := 400

/-- § 3 Abs 1 Satz 1 und 2: 95 v.H. der nachgewiesenen Kosten, höchstens 95 v.H. des Tarifbetrages. Die Verwaltungskommission kann 100 v.H. festlegen
(Satz 2, Z a bis c); `vkHundertFestgelegt` sagt, ob sie das für diesen Fall getan hat; bei offener Festlegung ist das Ergebnis `offen`.

* @key p3/abs1
-/
def kostenersatzAbs1 (kosten tarif : Nat) (vkHundertFestgelegt : Wertung) : Ergebnis :=
  match vkHundertFestgelegt with
  | ja => hoechstens 100 kosten tarif
  | nein => hoechstens grundProzent kosten tarif
  | offen => .offen

/-- § 3 Abs 7: ärztliche Hilfe einschließlich Zahnhilfe, Zahnersatz und Kieferregulierung, 100 v.H. der nachgewiesenen Kosten, höchstens 100 v.H.
des Tarifbetrages; außer tagesklinisch oder stationär (nicht gerechnet, `offen`).

* @key p3/abs7
-/
def aerztlicheHilfe (kosten tarif : Nat) (stationaerOderTagesklinisch : Bool) : Ergebnis :=
  if stationaerOderTagesklinisch then .offen
  else hoechstens aerztlichProzent kosten tarif

/-- § 3 Abs 8: die Leistungen der Liste (lit a bis c) mit 100 v.H. der nachgewiesenen Kosten, höchstens 100 v.H. des Tarifbetrages. Liegt keine der
Leistungen vor (`nein`), sagt dieser Absatz nichts: `offen` (Abs 1, 7, 9 oder § 13 können gelten).

* @key p3/abs8
-/
def hundertProzentAbs8 (inListe : Wertung) (kosten tarif : Nat) : Ergebnis :=
  match inListe with
  | ja => hoechstens 100 kosten tarif
  | nein => .offen
  | offen => .offen

/-- § 3 Abs 9: Dienstunfall und Berufskrankheit, 100 v.H., solange die Verwaltungskommission nach § 61 Abs 3 lit b BLKUFG 1998 nichts anderes feststellt
(Eingabe `anderesFestgestellt`; ja oder offen ergibt `offen`).

* @key p3/abs9
-/
def dienstunfall (kosten tarif : Nat) (anderesFestgestellt : Wertung) : Ergebnis :=
  match anderesFestgestellt with
  | nein => hoechstens 100 kosten tarif
  | _ => .offen

/-- § 3 Abs 2: Kostenersatz für ein Heilmittel (Kassenpreis minus Rezeptgebühr; die Rezeptgebühr ist Eingabe).

* @key p3/abs2
-/
def heilmittelErsatz (kassenpreis rezeptgebuehr : Nat) : Ergebnis :=
  heilmittel kassenpreis rezeptgebuehr

/-- § 3 Abs 3: Rückerstattung an die Anspruchsberechtigten, je bezahlter Rezeptgebühr 4 Euro, in Cent.

* @key p3/abs3
-/
def rueckerstattung (zahlungen : Nat) : Nat :=
  rueckerstattungJeZahlung * zahlungen

/-- § 8 Abs 1 (Tabelle) mit der Ausnahme des § 8 Abs 2 für Sehbehelfe und Kontaktlinsen bis zum vollendeten 15. Lebensjahr.

* @key p8/abs1
* @key p8/abs2
-/
def gebrauchsdauer (b : Heilbehelf) (vollendeteJahre : Nat) : Nat :=
  gebrauchsdauerMonate b vollendeteJahre

/-- § 8 Abs 6 Satz 1: Neuanschaffung nach Verlust innerhalb der Mindestgebrauchsdauer, 95 v.H. des Rechnungsbetrages, höchstens 50 v.H. des Tarifes.
Außerhalb der Dauer ist das `offen`. Nicht gerechnet: Instandsetzung (Satz 2) und Härtefall (Satz 3), siehe Kopf.

* @key p8/abs6
-/
def verlust (rechnung tarif : Nat) (innerhalbDauer : Wertung) : Ergebnis :=
  verlustErsatz verlustProzent rechnung 50 tarif innerhalbDauer

/-- § 8 Abs 7: Heilbehelfe aus einem anderen Bundesland oder dem Ausland, 95 v.H. der nachgewiesenen Kosten, höchstens 95 v.H. des Tarifbetrages.

* @key p8/abs7
-/
def auslandHeilbehelf (kosten tarif : Nat) : Ergebnis :=
  hoechstens grundProzent kosten tarif

/-- § 9 Abs 1 Satz 2: Kostenersatz für beide Sehbehelfe bei den Grenzen 5 Dioptrien oder 2,5 Dioptrien Differenz (Eingabe in Hundertstel).

* @key p9/abs1
-/
def sehbehelfBeide (minderung differenz : Nat) : Wertung :=
  beideSehbehelfe minderung differenz

/-- § 9 Abs 2 Satz 1: der erste Sehbehelf 100 v.H. des Tarifes.

* @key p9/abs2
-/
def sehbehelfErster (tarif : Nat) : Ergebnis :=
  anteil sehbehelfErsterProzent tarif

/-- § 9 Abs 2 lit b: weiterer Sehbehelf innerhalb der Mindestgebrauchsdauer, 100 v.H. des Rechnungsbetrages, höchstens 50 v.H. des Tarifes. -/
def zweiterSehbehelf (rechnung tarif : Nat) (innerhalbDauer kombination : Wertung) : Ergebnis :=
  match kombination with
  | ja => (match innerhalbDauer with
    | ja => zweiSaetze 100 rechnung 50 tarif
    | _ => .offen)
  | _ => .offen

/-- § 12 Abs 1: Krankentransporte und notwendige Transporte von Schwangeren: die nachgewiesenen Kosten, höchstens 100 v.H. des Tarifbetrages.

* @key p12/abs1
-/
def krankentransport (kosten tarif : Nat) : Ergebnis :=
  hoechstens 100 kosten tarif

/-- § 12 Abs 2 Satz 1: Fahrtkosten zur nächstgelegenen geeigneten Behandlungsstelle, wenn die Entfernung mehr als 20 Kilometer in eine Fahrtrichtung
beträgt (Entfernung in Metern; Notwendigkeit und Nähe sind Eingabe).

* @key p12/abs2
-/
def fahrtkostenErsatz (entfernungMeter : Nat) (notwendigUndNaechstgelegen : Wertung) : Wertung :=
  fahrtkosten entfernungMeter notwendigUndNaechstgelegen

/-- § 14 Abs 1, 2 (Nachweis vor dem Antritt), 4 und 5: Kostenersatz für einen Kuraufenthalt (Dauer drei Wochen oder besondere Gründe; höchstens
ein Kuraufenthalt innerhalb eines Jahres und zwei innerhalb von fünf Jahren; Zählung der Eingaben als Lesart).

* @key p14/abs1
* @key p14/abs2
* @key p14/abs4
* @key p14/abs5
-/
def kur (tage : Nat) (beruecksichtigungswuerdig nachweis direktverrechnung : Wertung) (kurImJahr kurInFuenfJahren : Nat) : Wertung :=
  kuraufenthalt tage beruecksichtigungswuerdig nachweis direktverrechnung kurImJahr kurInFuenfJahren

/-- § 14 Abs 6 Satz 2: mindestens 20 Anwendungen in drei Wochen gelten als angemessen.

* @key p14/abs6
-/
def kuranwendungen (anwendungen tage : Nat) : Wertung :=
  kuranwendungenAngemessen anwendungen tage

/-- Fassung seit 14. Juli 2026 (RIS): vor diesem Tag gilt die Vorfassung, deren Wortlaut nicht gelesen ist; `kostenersatzAm` gibt dann `offen`. -/
def fassungAb : Datum := ⟨2026, 7, 14⟩

/-- § 3 Abs 1 am Stichtag (Tag der Leistung): vor dem Geltungsbeginn der Fassung `offen`, sonst `kostenersatzAbs1`. -/
def kostenersatzAm (stichtag : Datum) (kosten tarif : Nat) (vkHundertFestgelegt : Wertung) : Ergebnis :=
  if Datum.lt stichtag fassungAb then .offen else kostenersatzAbs1 kosten tarif vkHundertFestgelegt

/-- Kosten über dem Tarif ergeben den Tarifanteil (95 v.H. des Tarifs). -/
theorem beamte_abs1_deckel_tarif (k t : Nat) (h : t ≤ k) :
    kostenersatzAbs1 k t nein = anteil grundProzent t := by
  unfold kostenersatzAbs1 hoechstens
  rw [Nat.min_eq_right h]

/-- Nicht-Leerheit: 95 v.H. von 10 000 Cent bei Tarif 20 000 Cent sind 9 500 Cent; bei Kosten 30 000 und Tarif 20 000 sind es 19 000 Cent. -/
example : kostenersatzAbs1 10000 20000 nein = .betrag 9500 := by decide
example : kostenersatzAbs1 30000 20000 nein = .betrag 19000 := by decide
example : kostenersatzAbs1 30000 20000 ja = .betrag 20000 := by decide
example : kostenersatzAbs1 30000 20000 offen = .offen := by decide
example : kostenersatzAbs1 1 1 nein = .nichtGanzCent := by decide

/-- Beispiel: 100 v.H. der ärztlichen Hilfe einschließlich Zahnhilfe: 10 000 Cent; stationär bleibt offen. -/
example : aerztlicheHilfe 10000 20000 false = .betrag 10000 := by decide
example : aerztlicheHilfe 10000 20000 true = .offen := by decide

/-- Beispiel: Liste des § 3 Abs 8 mit 100 v.H.; Dienstunfall nicht anders festgestellt: 10 000 Cent. -/
example : hundertProzentAbs8 ja 10000 20000 = .betrag 10000 := by decide
example : dienstunfall 10000 20000 nein = .betrag 10000 := by decide

/-- Beispiel: Heilmittel mit 10,00 Euro Kassenpreis und 7,55 Euro Rezeptgebühr: 2,45 Euro. Zwölf bezahlte Rezepte ergeben 48 Euro Rückerstattung. -/
theorem beamte_heilmittel_zahlungsbeispiel :
    heilmittelErsatz 1000 755 = .betrag 245 ∧ rueckerstattung 12 = 4800 := by
  decide

/-- Beispiel: Verlust innerhalb der Dauer, Kosten unter dem Tarif: 95 v.H. von 10 000 Cent sind 9 500 Cent; über dem Tarif: 50 v.H. des Tarifes. -/
example : verlust 10000 20000 ja = .betrag 9500 := by decide
example : verlust 30000 10000 ja = .betrag 5000 := by decide
example : verlust 10000 20000 nein = .offen := by decide

/-- Beispiel: Sehbehelf unter 15: sechs Monate; ab 15 die Grundzahl von zwölf Monaten für Kontaktlinsen. -/
example : gebrauchsdauer .sehbehelf 14 = 6 := by decide
example : gebrauchsdauer .kontaktlinse 15 = 12 := by decide

/-- Beispiel: erster Sehbehelf 100 v.H. von 20 000 Cent: 20 000 Cent. -/
example : sehbehelfErster 20000 = .betrag 20000 := by decide

/-- Beispiel: Ein zweiter weiterer Sehbehelf innerhalb der Dauer: 100 v.H. der Rechnung, bei 30 000 Cent Rechnung und 10 000 Cent Tarif höchstens 5 000 Cent. -/
theorem zweiter_sehbehelf_beispiel : zweiterSehbehelf 30000 10000 ja ja = .betrag 5000 := by decide

/-- Beispiel: eine Kur im letzten Jahr schließt eine zweite aus. -/
theorem beamte_kur_zweiter_im_jahr_nein : kur 21 offen ja ja 1 0 = nein := by decide
example : kur 21 offen ja ja 0 0 = ja := by decide

/-- Beispiel: 90 Kilometer notwendige Fahrt: Fahrtkosten werden ersetzt; 20 Kilometer nicht. -/
example : fahrtkostenErsatz 90000 ja = ja := by decide
example : fahrtkostenErsatz 20000 ja = nein := by decide

/-- Beispiel: ab dem ersten Tag der Fassung gerechnet, am Vortag `offen`. -/
example : kostenersatzAm ⟨2026, 7, 14⟩ 30000 20000 nein = .betrag 19000 ∧ kostenersatzAm ⟨2026, 7, 13⟩ 30000 20000 nein = .offen := by decide +kernel

example : kostenersatzAbs1 1000 900 .nein = anteil grundProzent 900 := beamte_abs1_deckel_tarif 1000 900 (by decide)

end AustrianLawLean.TirolKrankenfuersorge.Landesbeamte
