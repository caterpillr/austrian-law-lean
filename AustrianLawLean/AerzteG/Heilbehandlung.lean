import AustrianLawLean.ABGB.ErwachsenenschutzBehandlung

/-!
# Behandlung ohne Einwilligung und Erste Hilfe (§ 48 ÄrzteG 1998, § 110 StGB)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998,
Gesetzesnummer 10011138): § 48 (`NOR12142686`, seit 11. November 1998 unverändert). Strafgesetzbuch
(Gesetzesnummer 10002296): § 110 (`NOR12029653`). Eine kundgemachte künftige Fassung dieser Paragraphen gibt
es nicht (Abfrage mit Fassungsdatum 1. Jänner 2028 liefert dieselben Dokumentnummern).

Zitate:
* **§ 48 ÄrzteG:** „Der Arzt darf die Erste Hilfe im Falle drohender Lebensgefahr nicht verweigern.“
* **§ 110 Abs 1 StGB:** „Wer einen anderen ohne dessen Einwilligung, wenn auch nach den Regeln der
  medizinischen Wissenschaft, behandelt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis
  zu 360 Tagessätzen zu bestrafen.“
* **§ 110 Abs 2 StGB:** „Hat der Täter die Einwilligung des Behandelten in der Annahme nicht eingeholt, daß
  durch den Aufschub der Behandlung das Leben oder die Gesundheit des Behandelten ernstlich gefährdet wäre, so
  ist er nach Abs. 1 nur zu bestrafen, wenn die vermeintliche Gefahr nicht bestanden hat und er sich dessen
  bei Aufwendung der nötigen Sorgfalt (§ 6) hätte bewußt sein können.“
* **§ 110 Abs 3 StGB:** „Der Täter ist nur auf Verlangen des eigenmächtig Behandelten zu verfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "StGB §110" --gericht Justiz --text` (2 Treffer, beide gelesen).
* **OGH RS0120300** (4Ob121/05f, `ECLI:AT:OGH0002:2005:RS0120300`, zu ABGB § 1311 und StGB § 110 Abs 1): »Hat die ohne
  wirksame Einwilligung des Patienten vorgenommene Operation nachteilige Folgen, so besteht das
  haftungsbegründende Verhalten in der mangelnden Aufklärung über den Operateur und nicht in der Operation
  durch einen anderen als den vereinbarten Arzt. Die mangelnde Aufklärung über den Operateur bewirkt die
  Unwirksamkeit der Einwilligung in die Operation; bereits damit wird die Haftung für die nachteiligen Folgen
  wegen Verletzung eines Schutzgesetzes begründet.« Der Rechtssatz betrifft die Aufklärung über den
  Operateur; die Verallgemeinerung, dass **jede** mangelnde Aufklärung die Einwilligung unwirksam macht, ist hier
  **Lehre und Analogie** (Parameter `aufgeklaert`), nicht Wortlaut des Rechtssatzes.
* **OGH RS0093203** (9Os121/84, `ECLI:AT:OGH0002:1984:RS0093203`): »Wenn auch der Behandlungsbegriff des § 110 StGB über
  jenen der Heilbehandlung hinausgeht und alle Behandlungen zu diagnostischen, therapeutischen,
  prophylaktischen oder schmerzlindernden Zwecken gleichermaßen umfaßt, so können darunter wissenschaftliche
  oder experimentelle Versuche an Menschen, die keiner derartigen Behandlung des Betroffenen dienen, nicht
  verstanden werden.« Das Modell behandelt nur Behandlungen im Sinn dieses Rechtssatzes.

## Befunde

* **Mit wirksamer Einwilligung kein Delikt (`einwilligung_kein_delikt`):** Wer eingewilligt hat und aufgeklärt
  wurde, wird nicht eigenmächtig behandelt.
* **Unwirksame Einwilligung (`mangelnde_aufklaerung_ohne_gefahr_strafbar`):** Wurde die Patientin
  nicht aufgeklärt, gilt ihre Einwilligung hier als unwirksam (Lehre, Analogie zu RS0120300), und die Behandlung ohne
  die Annahme einer Gefahr im Verzug ist eigenmächtig.
* **Gefahr im Verzug (`gefahr_bestanden_straflos`, `vermeintliche_gefahr_mit_sorgfalt_strafbar`,
  `vermeintliche_gefahr_unvermeidbar_straflos`):** Bestand die Gefahr wirklich, ist die Behandlung ohne Einwilligung
  nach Abs 2 nicht strafbar; bestand sie nicht, ist sie es nur, wenn der Irrtum bei gehöriger Sorgfalt zu
  vermeiden war.
* **Nur auf Verlangen (`verfolgung_nur_auf_verlangen`):** Das Delikt wird nur auf Verlangen der eigenmächtig
  Behandelten verfolgt (Abs 3).
* **Verbindung zum Erwachsenenschutz (`notfall_beide_ohne_zustimmung`):** Im Notfall braucht es bei einer nicht
  entscheidungsfähigen Person weder die Zustimmung des Vertreters (§ 253 Abs 3 ABGB, `ABGB.ErwachsenenschutzBehandlung`)
  noch ist die Behandlung nach § 110 Abs 2 StGB strafbar, wenn die Gefahr bestand.

**Annahmen:** Die Einwilligung ist die der entscheidungsfähigen Person selbst oder, bei fehlender
Entscheidungsfähigkeit, die zustimmungspflichtige Zustimmung nach den §§ 252 ff ABGB (hier als erklärte
Einwilligung). Die Wertungen „Gefahr ernstlich“, „nötige Sorgfalt“ sind Parameter.

## Nicht modelliert

* Die ausdrückliche Ablehnung der Behandlung, auch in einer verbindlichen Patientenverfügung (§ 253 Abs 4 ABGB, PatVG): `pruefung` kennt
  sie nicht; `gefahr_bestanden_straflos` und `notfall_beide_ohne_zustimmung` gelten daher nur, wenn keine Ablehnung vorliegt.
* Weitere Rechtfertigungsgründe (Notstand, mutmaßliche Einwilligung), die Frage, was eine Behandlung ist, und
  die Rechtsfolge im Einzelnen (Strafzumessung, Schadenersatz nach ABGB, Haftung für Aufklärungsfehler).
* Hilfeleistungspflichten außerhalb des ÄrzteG (etwa im StGB) und die Verteilung der Beweislast im
  Haftungsprozess.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 48 ÄrzteG, § 110 StGB (Erste Hilfe, eigenmächtige Heilbehandlung), OGH RS0120300, RS0093203 | `einwilligung_kein_delikt`, `mangelnde_aufklaerung_ohne_gefahr_strafbar`, `gefahr_bestanden_straflos`, `vermeintliche_gefahr_mit_sorgfalt_strafbar`, `vermeintliche_gefahr_unvermeidbar_straflos`, `verfolgung_nur_auf_verlangen`, `notfall_beide_ohne_zustimmung`

namespace AustrianLawLean.AerzteG.Heilbehandlung

/-! ## Erste Hilfe (§ 48 ÄrzteG) -/

/-- Folge für die Erste Hilfe. -/
inductive ErsteHilfe where
  /-- Die Ärztin oder der Arzt darf die Erste Hilfe nicht verweigern (§ 48). -/
  | darfNichtVerweigern
  /-- Von § 48 nicht erfasst; ob sonst eine Pflicht zur Hilfe besteht, sagt das Modell nicht. -/
  | nichtDurchParagraph48Geregelt
  deriving DecidableEq, Repr

/-- @key 10011138/p48/t1
    § 48 ÄrzteG: Bei drohender Lebensgefahr darf der Arzt die Erste Hilfe nicht verweigern. Ohne drohende
    Lebensgefahr ist die Rechtsfolge hier nicht geregelt (nicht: „darf verweigern“). -/
def ersteHilfe (drohendeLebensgefahr : Bool) : ErsteHilfe :=
  if drohendeLebensgefahr then .darfNichtVerweigern else .nichtDurchParagraph48Geregelt

/-- Beispiel (§ 48): Beide Ausgänge. -/
example : ersteHilfe true = .darfNichtVerweigern ∧ ersteHilfe false = .nichtDurchParagraph48Geregelt := by
  decide

/-! ## Eigenmächtige Heilbehandlung (§ 110 StGB) -/

/-- Die Behandlung mit den Merkmalen, auf die es ankommt. Keine Voreinstellungen. -/
structure Behandlung where
  /-- Die behandelte Person (oder, wenn sie nicht entscheidungsfähig ist, die zustimmungsberechtigte
      Person) hat in die Behandlung eingewilligt (Abs 1). -/
  einwilligungErklaert : Bool
  /-- Die Person ist vor der Einwilligung aufgeklärt worden (Lehre; OGH RS0120300 zur Aufklärung über den
      Operateur). -/
  aufgeklaert : Bool
  /-- Abs 2: Der Täter hat die Einwilligung in der Annahme nicht eingeholt, dass durch den Aufschub das Leben oder
      die Gesundheit der behandelten Person ernstlich gefährdet wäre. -/
  annahmeGefahrImVerzug : Bool
  /-- Abs 2: Die Gefahr hat tatsächlich bestanden. -/
  gefahrBestanden : Bool
  /-- Abs 2: Der Täter hätte sich bei Aufwendung der nötigen Sorgfalt bewusst sein können, dass die Gefahr
      nicht bestand. -/
  haetteIrrtumErkennenKoennen : Bool
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung von Abs 1 und 2. -/
inductive Ergebnis where
  /-- Eine wirksame Einwilligung liegt vor; der Tatbestand der eigenmächtigen Heilbehandlung ist nicht erfüllt. -/
  | wirksameEinwilligung
  /-- Ohne Einwilligung, aber nach Abs 2 nicht zu bestrafen (die Gefahr im Verzug bestand oder der Irrtum war nicht
      vermeidbar). -/
  | straflosNachAbs2
  /-- Eigenmächtige Heilbehandlung (Abs 1): Freiheitsstrafe bis zu sechs Monaten oder Geldstrafe bis zu
      360 Tagessätzen. -/
  | eigenmaechtig
  deriving DecidableEq, Repr

/-- Die Einwilligung ist wirksam: erklärt und die Person ist aufgeklärt. -/
def einwilligungWirksam (b : Behandlung) : Bool := b.einwilligungErklaert && b.aufgeklaert

/-- § 110 Abs 1 und 2 StGB. -/
def pruefung (b : Behandlung) : Ergebnis :=
  if einwilligungWirksam b then .wirksameEinwilligung
  else if b.annahmeGefahrImVerzug && (b.gefahrBestanden || !b.haetteIrrtumErkennenKoennen) then .straflosNachAbs2
  else .eigenmaechtig

/-- § 110 Abs 1: Höchststrafe in Monaten Freiheitsstrafe. -/
def hoechstFreiheitsstrafeMonate : Nat := 6

/-- § 110 Abs 1: Höchstzahl der Tagessätze bei Geldstrafe. -/
def hoechstTagessaetze : Nat := 360

/-- § 110 Abs 3: Der Täter ist nur auf Verlangen des eigenmächtig Behandelten zu verfolgen. -/
def verfolgbar (e : Ergebnis) (verlangtVerfolgung : Bool) : Bool :=
  decide (e = .eigenmaechtig) && verlangtVerfolgung

/-- Befund (§ 110 Abs 1): Mit wirksamer Einwilligung liegt keine eigenmächtige Heilbehandlung vor. -/
theorem einwilligung_kein_delikt (b : Behandlung) (h : b.einwilligungErklaert = true)
    (ha : b.aufgeklaert = true) : pruefung b = .wirksameEinwilligung := by
  simp [pruefung, einwilligungWirksam, h, ha]

/-- Befund (§ 110 Abs 1, Lehre): Ohne Aufklärung gilt die Einwilligung nicht als wirksam; ohne die Annahme
    einer Gefahr im Verzug ist die Behandlung eigenmächtig. -/
theorem mangelnde_aufklaerung_ohne_gefahr_strafbar (b : Behandlung) (ha : b.aufgeklaert = false)
    (hg : b.annahmeGefahrImVerzug = false) : pruefung b = .eigenmaechtig := by
  simp [pruefung, einwilligungWirksam, ha, hg]

/-- Befund (§ 110 Abs 2): Bestand die Gefahr im Verzug tatsächlich und hat der Täter sie angenommen, ist die
    Behandlung ohne wirksame Einwilligung nicht zu bestrafen. -/
theorem gefahr_bestanden_straflos (b : Behandlung) (hw : einwilligungWirksam b = false)
    (hn : b.annahmeGefahrImVerzug = true) (hb : b.gefahrBestanden = true) :
    pruefung b = .straflosNachAbs2 := by
  simp [pruefung, hw, hn, hb]

/-- Befund (§ 110 Abs 2): Bestand die vermeintliche Gefahr nicht und hätte der Irrtum bei Aufwendung der
    nötigen Sorgfalt erkannt werden können, ist die Behandlung strafbar. -/
theorem vermeintliche_gefahr_mit_sorgfalt_strafbar (b : Behandlung) (hw : einwilligungWirksam b = false)
    (hb : b.gefahrBestanden = false) (hs : b.haetteIrrtumErkennenKoennen = true) :
    pruefung b = .eigenmaechtig := by
  simp [pruefung, hw, hb, hs]

/-- Befund (§ 110 Abs 2): Bestand die vermeintliche Gefahr nicht, war der Irrtum aber auch bei gehöriger Sorgfalt
    nicht erkennbar, ist die Behandlung nach Abs 2 nicht zu bestrafen (sofern die Gefahr angenommen wurde). -/
theorem vermeintliche_gefahr_unvermeidbar_straflos (b : Behandlung) (hw : einwilligungWirksam b = false)
    (hn : b.annahmeGefahrImVerzug = true) (hs : b.haetteIrrtumErkennenKoennen = false) :
    pruefung b = .straflosNachAbs2 := by
  simp [pruefung, hw, hn, hs]

/-- Befund (§ 110 Abs 3): Ohne Verlangen der behandelten Person wird nie verfolgt. -/
theorem verfolgung_nur_auf_verlangen (e : Ergebnis) (v : Bool) (h : verfolgbar e v = true) : v = true := by
  simp [verfolgbar] at h
  exact h.2

/-- Eine Behandlung mit Einwilligung und Aufklärung. -/
def eingewilligt : Behandlung :=
  { einwilligungErklaert := true, aufgeklaert := true, annahmeGefahrImVerzug := false, gefahrBestanden := false,
    haetteIrrtumErkennenKoennen := false }

/-- Ein Notfall: keine Einwilligung eingeholt, in der Annahme einer Gefahr im Verzug, die tatsächlich bestand. -/
def notfall : Behandlung :=
  { eingewilligt with
    einwilligungErklaert := false
    annahmeGefahrImVerzug := true
    gefahrBestanden := true }

/-- Beispiele für alle drei Ausgänge von `pruefung`. -/
example :
    pruefung eingewilligt = .wirksameEinwilligung ∧
    pruefung { eingewilligt with einwilligungErklaert := false } = .eigenmaechtig ∧
    pruefung notfall = .straflosNachAbs2 := by
  decide

/-- Befund an einem Beispiel (Verbindung zu § 253 Abs 3 ABGB): Bei einer nicht entscheidungsfähigen Person im Notfall
    ist weder die Zustimmung des Vertreters erforderlich noch die Behandlung nach § 110 Abs 2 StGB strafbar, wenn
    die Gefahr bestand (der Satz zeigt es für `notfall` und eine Person ohne verbindliche Patientenverfügung, nicht für alle
    Fälle; eine ablehnende Patientenverfügung kennt `pruefung` nicht). -/
theorem notfall_beide_ohne_zustimmung :
    ({ entscheidungsfaehig := false, notfall := true } : ABGB.ErwachsenenschutzBehandlung.Behandlung).zustimmung
        = .keineZustimmungNoetigNotfall ∧
    pruefung notfall = .straflosNachAbs2 := by
  decide

/-- Beispiel (§ 110 Abs 3): Ohne Verlangen keine Verfolgung, mit Verlangen ja. -/
example : verfolgbar .eigenmaechtig false = false ∧ verfolgbar .eigenmaechtig true = true ∧
    verfolgbar .straflosNachAbs2 true = false := by
  decide

end AustrianLawLean.AerzteG.Heilbehandlung
