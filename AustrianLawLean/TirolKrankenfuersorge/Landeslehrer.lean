import AustrianLawLean.TirolKrankenfuersorge.Gemeinsam
import AustrianLawLean.Grundlagen.Datum

/-!
# Landeslehrer-Krankenfürsorgeordnung (Tirol, Gesetzesnummer 20001062): Kostenersatz

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Landeslehrer-Krankenfürsorgeordnung (Gesetzesnummer `20001062`), Abruf für den 2. Jänner 2027:
§ 3 (`LTI40055023`), § 3a (`LTI40055024`), § 8 (`LTI40055029`), § 9 (`LTI40055030`), § 12 (`LTI40055033`), § 14 (`LTI40055035`). Die Verordnung ist eine Verordnung der Verwaltungskommission
der Kranken- und Unfallfürsorge der Landeslehrer auf Grund des Beamten- und Lehrer-Kranken- und Unfallfürsorgegesetzes 1998 (BLKUFG 1998).
Das Bundesgesetz ist nicht gelesen.

Zitate (Wortlaut unverändert; die Prüfung gegen den RIS-Text liegt bei):
* § 3 Abs 1 Satz 1: „Er beträgt, sofern für die einzelnen Arten von Leistungen in der Anlage eine Höchstgrenze festgelegt und in dieser Verordnung nichts anderes bestimmt ist, 90 v. H. der nachgewiesenen Kosten, höchstens jedoch 90 v. H. des Tarifbetrages.“
* § 3 Abs 2 Satz 2: „Für jedes auf einem Rezept verordnete und auf Rechnung der Kranken- und Unfallfürsorge bezogene Heilmittel ist, soweit im Folgenden nichts anderes bestimmt wird, eine Rezeptgebühr in der Höhe von 7,55 Euro zu zahlen.“
* § 3 Abs 3: „Die Verwaltungskommission erstattet monatlich einen Anteil von 2 Euro pro bezahlter Rezeptgebühr an den Anspruchsberechtigten zurück.“
* § 3 Abs 7: „Die Höhe des Kostenersatzes für ärztliche Hilfe, soweit diese nicht tagesklinisch oder stationär erbracht wird und soweit es sich nicht um zahnärztliche Hilfe handelt, beträgt 95 v. H. der nachgewiesenen Kosten, höchstens jedoch 95 v. H. des Tarifbetrages.“
* § 8 Abs 6 Satz 1: „Bei Verlust des Heilbehelfes innerhalb der Mindestgebrauchsdauer wird für die Neuanschaffung ein einmaliger Kostenersatz in der Höhe von 90 v. H. des Rechnungsbetrages, höchstens jedoch 50 v. H. des Tarifes, gewährt.“
* § 9 Abs 2 Satz 1: „Bei optischen Sehbehelfen wird Kostenersatz für den ersten Sehbehelf in Höhe von 90 v. H. des Tarifes geleistet.“
* § 12 Abs 2 Satz 1: „Fahrtkosten werden für notwendige Fahrten zur/von der nächstgelegenen geeigneten Behandlungsstelle ersetzt, wenn die Entfernung mehr als 20 Kilometer in eine Fahrtrichtung beträgt.“

## Geltungsbeginn

Die Verordnung gilt seit ihrer Kundmachung (§ 16 Abs 1), die Fassung in der Abfrage seit 7. Juli 2026. Sie ersetzt die Verordnung vom 13. Jänner 2026
(VBl. Nr. 5/2026), deren Wortlaut nicht gelesen ist. Nur `kostenersatzAm` prüft den Stichtag (vor dem 7. Juli 2026 `offen`); die übrigen Funktionen kennen kein Datum. Das ist als offener Punkt vermerkt.

## Rechtsprechung

Abfrage unter dem Gesetzestitel (VwGH, LVwG, VfGH): kein Rechtssatz gefunden (Stand 2. Jänner 2027); Entscheidungstexte und Einzelbestimmungen nicht abgefragt.

## Befunde

* Der Grundsatz ist 90 v.H. (§ 3 Abs 1), die ärztliche Hilfe 95 v.H. (§ 3 Abs 7), die Leistungen der Liste des § 3 Abs 8 (darunter Zahnbehandlung für Angehörige bis 15 Jahre und Kieferregulierungen) 100 v.H. Zahnhilfe fällt nach dem Wortlaut nicht unter Abs 7; sie bekommt 90 v.H., wenn Abs 8 nicht greift.
* Die Rezeptgebühr ist hier 7,55 Euro (Wortlaut). Sie wird nach § 3 Abs 2 ab 1. Jänner jedes Jahres mit der Aufwertungszahl vervielfacht
  (§ 108a Abs 1 ASVG). Der Betrag des laufenden Jahres ist deshalb Eingabe.
* Der Ersatz ist „höchstens“ der Satz am Tarif: bei Kosten über dem Tarif gilt der Tarif, nicht die Rechnung (Satz `lehrer_abs1_deckel_tarif`).

## Annahmen

* Beträge in Cent; `nichtGanzCent` ist das Ergebnis, wenn der Satz keinen ganzen Cent ergibt (kein Rundungsgebot im Text).
* Eine Höchstgrenze ist für jede Leistung vorausgesetzt. Fehlt sie, legt die Verwaltungskommission den Betrag fest (§ 3 Abs 1 Schlussteil); das ist nicht gerechnet.
* § 8 Abs 2 verweist auf „Abs. 1 Z 9 und 13“. Gerechnet wird mit den Zeilen 9 und 14 (Sehbehelfe); Zeile 13 (Rollstühle) fällt nicht darunter. Der Beleg ist `gebrauchsdauerMonate .rollstuhl 14 = 60` (Gemeinsam).
* Kontaktlinsen sind die Zeile 9 „Kontaktlinsen (weich)“; harte Linsen sind nicht gerechnet.
* Die Tatsachen (stationär, Zahnhilfe, Festlegung der Verwaltungskommission nach § 3 Abs 1 Satz 2, Abs 8 Liste, Dienstunfall) sind Eingaben.
  Eine Festlegung der Verwaltungskommission ist `offen`, solange sie nicht bekannt ist.

## Nicht modelliert

* @nicht-modelliert p3/abs4: Heilmittel im Ausland: Apothekenverkaufspreis, Rezeptgebühr und Rückerstattung; eigener Rechenweg, nicht gerechnet.
* @nicht-modelliert p3/abs5: Differenzbetrag als Kostenanteil; folgt aus Abs 1 und 7 (Kosten minus Ersatz), nicht als eigene Funktion.
* @nicht-modelliert p3/abs6: Kostenanteil für Heilbehelfe (10 v.H. des Kassenpreises) und Mindestkostenanteil; der Mindestkostenanteil ist nicht gelesen.
* @nicht-modelliert p3/abs10: Umsatzsteuer und Vorsteuerausgleichszuschlag nach BGBl. Nr. 746/1996 (Gesundheits- und Sozialbereich-Beihilfengesetz); Bundesgesetz nicht gelesen. Die Privatleistung eines Vertragspartners gibt keinen Kostenersatz (Satz 3); nicht gerechnet, das Modell rechnet den Satz ohne diesen Ausschluss.
* @nicht-modelliert p3/abs11: Kostennachweis; die Form ist Eingabe, nicht gerechnet.
* @nicht-modelliert p3a/abs1: Angehörige mit eigener Krankenversicherung oder Anspruch nach einer Krankenfürsorgeeinrichtung bekommen nur die Sonderklasse (Anstaltspflege); die Funktionen dieses Moduls gelten für sie nicht. Die Eingabe muss das ausschließen.
* @nicht-modelliert p3a/abs2: Kieferregulierung und Sehbehelfe für Kinder bis 18 Jahre aus Angehörigen-Sicht; nicht gerechnet.
* @nicht-modelliert p8/abs3: Heilbehelfe ohne Mindestgebrauchsdauer; Abnutzung ist Eingabe.
* @nicht-modelliert p8/abs4: Leihweise überlassene Heilbehelfe; kein Ersatz für Anschaffung oder Miete (Ausnahme akut notwendige), Ausnahme nicht gerechnet.
* @nicht-modelliert p8/abs5: Miete von Heilbehelfen zu 100 v.H. (ohne Sehbehelfe); eigene Zeile später.
* @nicht-modelliert p8/abs8: Rückgabe wiederverwendbarer Heilbehelfe; Pflicht ohne Rechenwert.
* @nicht-modelliert p8/abs9: Höchsttarif (100 v.H. des Gehalts eines Landesbeamten der Dienstklasse V, Stufe 2); das Gehalt ist nicht gelesen.
* @nicht-modelliert p9/abs1: Wahl zwischen Brille und Kontaktlinsen (Satz 1) und Sehbehelf-Arten nach Abs 2 lit a; Eingabe, nicht gerechnet.
* @nicht-modelliert p9/abs3: Lichtschutz bei den Erkrankungen der Liste lit a bis k; der Tatbestand ist eine Eingabe, nicht gerechnet.
* @nicht-modelliert p14/abs3: Höhe des Ersatzes für Sonderleistungen (vertraglich vereinbartes Entgelt oder Tarif); die Entgelte sind Eingaben.

* Voraussetzungen, die die Funktionen dieses Moduls nicht prüfen (der Aufrufer muss sie ausschließen): Leistung durch Arzt oder Berechtigte (§ 2 Abs 1); kein Ersatz bei Behandlung durch sich selbst oder Angehörige (§ 6 Abs 2); Heilmittel außerhalb des Erstattungskodex nur mit Bewilligung und kein Ersatz für Gratisimpfungen (§ 7 Abs 3 und 5).
* Die Tiroler Aufwertungszahl-Verordnungen (20000729, 20000812) ergehen nach dem Tiroler Teilhabegesetz und betreffen die Rezeptgebühr nicht.
* § 13: allgemeine Vorsorgeuntersuchung (einmal jährlich) und behördlich angeordnete Seuchenmaßnahmen mit 100 v.H. der Tarife; für sie gelten die Sätze der Funktionen dieses Moduls nicht.
* Nicht gerechnet: § 8 Abs 6 Satz 2 (Instandsetzung; Gesamtgrenze 50 v.H. des Tarifes über mehrere Reparaturen, „einmalig“) und Satz 3 (medizinisch oder sozial begründete Fälle bis 90 v.H. des Tarifes); § 8 Abs 1 Vorbehalt „§ 43 Abs 3 BLKUFG 1998“ und Sehstärkebedingung der Zeile 14 (Sehbehelfe, 0,5 Dioptrien).
* Nicht gerechnet: das Absehen von der Rezeptgebühr (§ 3 Abs 2 letzter Satz); § 4 (Leistungen in anderen Ländern und im Ausland, 100 v.H. in mehreren Fällen); § 5 (außerordentliche Unterstützung); § 11 (Anstaltspflege, 100 v.H. der Gebührenklasse); § 14 Abs 5 Satz 2 (ärztlich verordnete Kuranwendungen).
* Zweiter Sehbehelf (§ 9 Abs 2 lit b): nur mit Kombination Gleitsicht zu Fern- oder Nahbehelf; ohne Kombination `offen`. Die Einmaligkeit ist nicht geprüft.

## Vorschriften mit Bezug zu anderen Normen

Die Tarife der Anlagen, die Höchstgrenzen und die Rezeptgebühr-Anpassung stehen nicht in dieser Datei. Der Text ist die Verordnung; die
Die Aufwertungszahl nach § 108a ASVG und das BLKUFG 1998 sind nicht in diesem Modul gerechnet.

-/

-- Modultabelle: §§ 3, 8, 9, 12, 14 Landeslehrer-Krankenfürsorgeordnung (Tirol, 20001062): Kostenersatz in Prozent, Rezeptgebühr, Sehbehelfe, Kur, Fahrtkosten | `lehrer_kostenersatz_abs1_90`, `lehrer_abs1_deckel_tarif`, `lehrer_heilmittel_zahlungsbeispiel`, `lehrer_kur_zweiter_im_jahr_nein`

namespace AustrianLawLean.TirolKrankenfuersorge.Landeslehrer

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.TirolKrankenfuersorge.Gemeinsam

/-- Grundsatz nach § 3 Abs 1 Satz 1 (v.H.). -/
def grundProzent : Nat := 90

/-- Ärztliche Hilfe nach § 3 Abs 7 (v.H.). -/
def aerztlichProzent : Nat := 95

/-- Erster Sehbehelf nach § 9 Abs 2 (v.H. des Tarifes). -/
def sehbehelfErsterProzent : Nat := 90

/-- Heilbehelf bei Verlust oder Beschädigung nach § 8 Abs 6 (v.H. des Rechnungsbetrages; die Grenze ist 50 v.H. des Tarifes). -/
def verlustProzent : Nat := 90

/-- Rezeptgebühr nach dem Wortlaut des § 3 Abs 2 in Cent (7,55 Euro). Ab 1. Jänner jedes Jahres vervielfacht; Eingabe. -/
def rezeptgebuehrWortlaut : Nat := 755

/-- Rückerstattung nach § 3 Abs 3 je bezahlter Rezeptgebühr in Cent (2 Euro). -/
def rueckerstattungJeZahlung : Nat := 200

/-- § 3 Abs 1 Satz 1 und 2: 90 v.H. der nachgewiesenen Kosten, höchstens 90 v.H. des Tarifbetrages. Die Verwaltungskommission kann 100 v.H. festlegen
(Satz 2, Z a bis c); `vkHundertFestgelegt` sagt, ob sie das für diesen Fall getan hat. Ohne Festlegung gilt der Grundsatz, bei offener Festlegung ist das
Ergebnis `offen`.

* @key p3/abs1
-/
def kostenersatzAbs1 (kosten tarif : Nat) (vkHundertFestgelegt : Wertung) : Ergebnis :=
  match vkHundertFestgelegt with
  | ja => hoechstens 100 kosten tarif
  | nein => hoechstens grundProzent kosten tarif
  | offen => .offen

/-- § 3 Abs 7: ärztliche Hilfe, außer tagesklinisch oder stationär und außer Zahnhilfe, 95 v.H. der nachgewiesenen Kosten, höchstens 95 v.H. des
Tarifbetrages. Die stationären und zahnärztlichen Fälle sind hier nicht gerechnet (`offen`).

* @key p3/abs7
-/
def aerztlicheHilfe (kosten tarif : Nat) (stationaerOderTagesklinisch zahnhilfe : Bool) : Ergebnis :=
  if stationaerOderTagesklinisch || zahnhilfe then .offen
  else hoechstens aerztlichProzent kosten tarif

/-- § 3 Abs 8: die Leistungen der Liste (lit a bis d) mit 100 v.H. der nachgewiesenen Kosten, höchstens 100 v.H. des Tarifbetrages. Liegt keine der
Leistungen vor (`nein`), sagt dieser Absatz nichts: `offen` (Abs 1, 7, 9 oder § 13 können gelten).

* @key p3/abs8
-/
def hundertProzentAbs8 (inListe : Wertung) (kosten tarif : Nat) : Ergebnis :=
  match inListe with
  | ja => hoechstens 100 kosten tarif
  | nein => .offen
  | offen => .offen

/-- § 3 Abs 9: Dienstunfall und Berufskrankheit, 100 v.H., solange die Verwaltungskommission nach § 61 Abs 3 lit b BLKUFG 1998 nichts anderes feststellt.
Die Feststellung (`anderesFestgestellt`) ist Eingabe; ist sie ja oder offen, ist das Ergebnis offen.

* @key p3/abs9
-/
def dienstunfall (kosten tarif : Nat) (anderesFestgestellt : Wertung) : Ergebnis :=
  match anderesFestgestellt with
  | nein => hoechstens 100 kosten tarif
  | _ => .offen

/-- § 3 Abs 2: Kostenersatz für ein Heilmittel (Kassenpreis minus Rezeptgebühr nach dem Wortlaut).

* @key p3/abs2
-/
def heilmittelErsatz (kassenpreis rezeptgebuehr : Nat) : Ergebnis :=
  heilmittel kassenpreis rezeptgebuehr

/-- § 3 Abs 3: Rückerstattung an die Anspruchsberechtigten, je bezahlter Rezeptgebühr 2 Euro, in Cent.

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

/-- § 8 Abs 6 Satz 1: Neuanschaffung nach Verlust innerhalb der Mindestgebrauchsdauer, 90 v.H. des Rechnungsbetrages, höchstens 50 v.H. des Tarifes.
Außerhalb der Dauer ist das `offen`. Nicht gerechnet: Instandsetzung (Satz 2) und Härtefall (Satz 3), siehe Kopf.

* @key p8/abs6
-/
def verlust (rechnung tarif : Nat) (innerhalbDauer : Wertung) : Ergebnis :=
  verlustErsatz verlustProzent rechnung 50 tarif innerhalbDauer

/-- § 8 Abs 7: Heilbehelfe aus einem anderen Bundesland oder dem Ausland, 90 v.H. der nachgewiesenen Kosten, höchstens 90 v.H. des Tarifbetrages.

* @key p8/abs7
-/
def auslandHeilbehelf (kosten tarif : Nat) : Ergebnis :=
  hoechstens grundProzent kosten tarif

/-- § 9 Abs 1 Satz 2: Kostenersatz für beide Sehbehelfe bei den Grenzen 5 Dioptrien oder 2,5 Dioptrien Differenz (Eingabe in Hundertstel).

* @key p9/abs1
-/
def sehbehelfBeide (minderung differenz : Nat) : Wertung :=
  beideSehbehelfe minderung differenz

/-- § 9 Abs 2: der erste Sehbehelf 90 v.H. des Tarifes. Der zweite (Lesart: Abs 2 lit b, innerhalb der Mindestgebrauchsdauer) 90 v.H. des
Rechnungsbetrages, höchstens 50 v.H. des Tarifes.

* @key p9/abs2
-/
def sehbehelfErster (tarif : Nat) : Ergebnis :=
  anteil sehbehelfErsterProzent tarif

/-- § 9 Abs 2 lit b: weiterer Sehbehelf innerhalb der Mindestgebrauchsdauer, 90 v.H. des Rechnungsbetrages, höchstens 50 v.H. des Tarifes. -/
def zweiterSehbehelf (rechnung tarif : Nat) (innerhalbDauer kombination : Wertung) : Ergebnis :=
  match kombination with
  | ja => (match innerhalbDauer with
    | ja => zweiSaetze 90 rechnung 50 tarif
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

/-- § 14 Abs 1, 2 (Nachweis vor dem Antritt), 4 und 5: Kostenersatz für einen Kuraufenthalt, Dauer genau drei Wochen oder besondere Gründe;
höchstens ein Kuraufenthalt innerhalb eines Jahres und zwei innerhalb von fünf Jahren (Zählung der Eingaben: Lesart, siehe Kopf).
Der Genesungsaufenthalt nach § 14 Abs 2 Satz 2 ist nicht gerechnet.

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

/-- Fassung seit 7. Juli 2026 (RIS): vor diesem Tag gilt die Vorfassung, deren Wortlaut nicht gelesen ist; die Funktion `kostenersatzAm` gibt dann `offen`. -/
def fassungAb : Datum := ⟨2026, 7, 7⟩

/-- § 3 Abs 1 am Stichtag (Tag der Leistung): vor dem Geltungsbeginn der Fassung `offen`, sonst `kostenersatzAbs1`. -/
def kostenersatzAm (stichtag : Datum) (kosten tarif : Nat) (vkHundertFestgelegt : Wertung) : Ergebnis :=
  if Datum.lt stichtag fassungAb then .offen else kostenersatzAbs1 kosten tarif vkHundertFestgelegt

/-- Grundsatz mit Obergrenze: Kosten über dem Tarif ergeben den Tarifanteil (hier 90 v.H. von 20 000 Cent). -/
theorem lehrer_abs1_deckel_tarif (k t : Nat) (h : t ≤ k) :
    kostenersatzAbs1 k t nein = anteil grundProzent t := by
  unfold kostenersatzAbs1 hoechstens
  rw [Nat.min_eq_right h]

/-- Nicht-Leerheit: der Grundsatz gibt 9 000 Cent bei Kosten 10 000 und Tarif 20 000, und 18 000 Cent bei Kosten 30 000 und Tarif 20 000. -/
example : kostenersatzAbs1 10000 20000 nein = .betrag 9000 := by decide
example : kostenersatzAbs1 30000 20000 nein = .betrag 18000 := by decide
example : kostenersatzAbs1 30000 20000 ja = .betrag 20000 := by decide
example : kostenersatzAbs1 30000 20000 offen = .offen := by decide
example : kostenersatzAbs1 1 1 nein = .nichtGanzCent := by decide

/-- Beispiel: 90 v.H. einer Rechnung von 10 000 Cent sind 9 000 Cent, wenn der Tarif mit 20 000 Cent darüber liegt. -/
theorem lehrer_kostenersatz_abs1_90 : kostenersatzAbs1 10000 20000 nein = .betrag 9000 := by decide

/-- Beispiel: Ärztliche Hilfe, 10 000 Cent Rechnung, Tarif 20 000 Cent: 9 500 Cent; stationär bleibt offen. -/
example : aerztlicheHilfe 10000 20000 false false = .betrag 9500 := by decide
example : aerztlicheHilfe 10000 20000 false true = .offen := by decide

/-- Beispiel: Abs 8 Liste (100 v.H.) und Abs 9 (Dienstunfall, nicht festgestellt): 10 000 Cent. -/
example : hundertProzentAbs8 ja 10000 20000 = .betrag 10000 := by decide
example : dienstunfall 10000 20000 nein = .betrag 10000 := by decide
example : dienstunfall 10000 20000 ja = .offen := by decide

/-- Beispiel: Heilmittel mit 10,00 Euro Kassenpreis und der Rezeptgebühr nach dem Wortlaut: 2,45 Euro Ersatz. Zwölf bezahlte Rezepte ergeben 24 Euro Rückerstattung. -/
theorem lehrer_heilmittel_zahlungsbeispiel :
    heilmittelErsatz 1000 rezeptgebuehrWortlaut = .betrag 245 ∧ rueckerstattung 12 = 2400 := by
  decide

/-- Beispiel: Verlust innerhalb der Dauer: 9 000 Cent; Rechnung über dem Tarif: 5 000 Cent (50 v.H. des Tarifes). -/
example : verlust 10000 20000 ja = .betrag 9000 := by decide
example : verlust 30000 10000 ja = .betrag 5000 := by decide
example : verlust 10000 20000 nein = .offen := by decide

/-- Beispiel: Kontaktlinsen bis zum 15. Lebensjahr sechs Monate, danach zwölf. -/
example : gebrauchsdauer .kontaktlinse 14 = 6 := by decide
example : gebrauchsdauer .kontaktlinse 15 = 12 := by decide

/-- Beispiel: erster Sehbehelf 90 v.H. von 20 000 Cent: 18 000 Cent. -/
example : sehbehelfErster 20000 = .betrag 18000 := by decide

/-- Beispiel: Kur in drei Wochen mit Nachweis; eine Kur im letzten Jahr schließt eine zweite aus. -/
theorem lehrer_kur_zweiter_im_jahr_nein : kur 21 offen ja ja 1 0 = nein := by decide
example : kur 21 offen ja ja 0 0 = ja := by decide

/-- Beispiel: 90 000 Meter (90 Kilometer) sind notwendig und nächstgelegen: Fahrtkosten werden ersetzt. -/
example : fahrtkostenErsatz 90000 ja = ja := by decide
example : fahrtkostenErsatz 20000 ja = nein := by decide

/-- Beispiel: ab dem ersten Tag der Fassung gerechnet, am Vortag `offen`. -/
example : kostenersatzAm ⟨2026, 7, 7⟩ 30000 20000 nein = .betrag 18000 ∧ kostenersatzAm ⟨2026, 7, 6⟩ 30000 20000 nein = .offen := by decide +kernel

example : kostenersatzAbs1 1000 900 .nein = anteil grundProzent 900 := lehrer_abs1_deckel_tarif 1000 900 (by decide)

end AustrianLawLean.TirolKrankenfuersorge.Landeslehrer
