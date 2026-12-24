import AustrianLawLean.GGG.TarifBetraege
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Mehrbetrag (GGG § 31)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 31 (`NOR40232523`).

Zitate:
* **§ 31 Abs 1 GGG:** „Wird der Anspruch des Bundes auf eine Gebühr mit der Überreichung der Eingabe (§ 2 Z 1 lit. a bis c, e, h, j,
  Z 2 und 7) begründet und ist die Gebühr nicht oder nicht vollständig beigebracht worden oder ist eine Einziehung von Gerichts- oder
  Justizverwaltungsgebühren (§ 4 Abs. 3 bis 5) erfolglos geblieben, so ist von den zur Zahlung verpflichteten Personen neben der
  fehlenden Gebühr ein Mehrbetrag von 23 Euro … zu erheben.“
* **§ 31 Abs 2 GGG:** „Für den Mehrbetrag nach Abs. 1 haften als Bürge und Zahler mit den zur Zahlung der Gebühr verpflichteten
  Personen die Bevollmächtigten und die gesetzlichen Vertreter, die den Schriftsatz, durch dessen Überreichung der Anspruch des Bundes
  auf die Gebühr begründet wird, verfaßt oder überreicht haben. Ein nach § 64 Abs. 1 Z 3 ZPO beigegebener Rechtsanwalt haftet nicht
  für den Mehrbetrag nach Abs. 1.“
* **§ 31 Abs 3 GGG:** „Der Mehrbetrag nach Abs. 1 ist jedoch nicht zu entrichten, wenn die Entrichtung der Gebühren spätestens am Tag
  der Überreichung der Eingabe auf das Konto des Gerichts veranlasst wurde und der Betrag innerhalb von zehn Tagen nach Fälligkeit
  (§ 2) bei Gericht eingelangt ist oder dem Konto des Gerichts gutgeschrieben wird.“
* **§ 31 Abs 5 GGG:** „In Ansehung von Eintragungsgebühren nach Tarifpost 9 lit. b ist jedoch kein Mehrbetrag nach Abs. 1 zu
  entrichten, wenn die Abbuchung und Einziehung erst später als drei Monate nach der Eintragung ganz oder teilweise erfolglos
  geblieben ist.“

## Befunde

**Befund:** Wer die Gebühr nach dem Zahlungsauftrag immer noch schuldet oder dessen Konto nicht belastet werden kann, zahlt
zusätzlich 30 Euro; wer rechtzeitig oder vor dem Zahlungsauftrag zahlt, nicht (`ggg31_fristgerechte_zahlung_befreit`,
`ggg31_vor_zahlungsauftrag_bezahlt_befreit`).

**Befund:** Scheitert die Einziehung, hängt der Mehrbetrag nicht an der Überreichung eines Schriftsatzes
(`ggg31_einziehung_ohne_ueberreichung`).

## Lesarten

* „Innerhalb von zehn Tagen“ (Abs 3): Fällt der zehnte Tag auf den 24. Dezember oder den Karfreitag, gehen Art 5 EuFrÜb und
  § 33 Abs 2 AVG auseinander; dazwischen ist das Ergebnis `offen`. § 6b Abs 1 GEG (`NOR40243627`) verweist für das Verfahren der
  Einbringung auf das GOG (ohne § 91) und ergänzend auf das AVG; ob das auch die Frist des § 31 Abs 3 GGG erfasst, ist nicht
  entschieden.
* Der zweite Fall des Abs 1 (erfolglose Einziehung) setzt keine Überreichung voraus: Abs 5 nennt Eintragungsgebühren nach TP 9
  lit b, deren Anspruch erst mit der Eintragung entsteht (§ 2 Z 4), und Z 4 steht nicht in der Aufzählung des Abs 1.
* „Drei Monate nach der Eintragung“ (Abs 5): Der Mehrbetrag entfällt, wenn die Einziehung nach dem Monatstag scheitert
  (`Datum.plusMonate`); scheitert sie am Monatstag selbst, bleibt er.

## Rechtsprechung

Abfrage beim RIS am 24. Dezember 2026: `GGG §31` beim VwGH 29 Treffer (20 im Volltext abgerufen), beim VfGH 4 (alle abgerufen),
bei der Justiz keiner; die 557 Treffer beim Bundesverwaltungsgericht wurden nicht gelesen.

* VwGH 29. Juli 2004, 2004/16/0091 (ebenso 26. September 2006, 2006/16/0066, mit Hinweis auf 17. Dezember 1992, 91/16/0135), zu
  älteren Fassungen: »Ein Mehrbetrag entsteht nur dann, wenn eine Gerichtsgebühr bis zum Zeitpunkt der Erlassung eines
  Zahlungsauftrages nicht beigebracht worden ist.« Trägt in `mehrbetrag` die Frage, ob die Gebühr vor dem Zahlungsauftrag entrichtet wurde.
* VwGH 16. Dezember 2004, 2004/16/0129, und 29. April 2013, 2010/16/0089: Der Mehrbetrag ist keine Strafe, sondern eine
  objektive Säumnisfolge; »Ein schuldhaftes Verhalten ist somit nicht Voraussetzung für die Vorschreibung dieser
  Gebührenerhöhung«. Das Modell fragt nach keinem Verschulden.
* VwGH 29. April 2013, 2012/16/0197: Bevollmächtigte und gesetzliche Vertreter haften nach Abs 2 nur für den Mehrbetrag, nicht
  für die Pauschalgebühr. `haftetAlsBuerge` beantwortet nur die Haftung für den Mehrbetrag.
* VfGH 26. Juni 2024, G23/2024: Ein Individualantrag zu § 31 wurde zurückgewiesen; keine Entscheidung in der Sache.

## Spannungen

### Kein Mehrbetrag, wenn die Gebühr vor dem Zahlungsauftrag entrichtet wird
**Art:** Höchstgericht

**Wortlaut:** § 31 Abs 3 GGG: „Der Mehrbetrag nach Abs. 1 ist jedoch nicht zu entrichten, wenn die Entrichtung der Gebühren spätestens
am Tag der Überreichung der Eingabe auf das Konto des Gerichts veranlasst wurde und der Betrag innerhalb von zehn Tagen nach
Fälligkeit (§ 2) bei Gericht eingelangt ist oder dem Konto des Gerichts gutgeschrieben wird.“ (`NOR40232523`)

**Rechtsprechung:** VwGH 29. Juli 2004, 2004/16/0091, zu einer älteren Fassung: »Ein Mehrbetrag entsteht nur dann, wenn eine
Gerichtsgebühr bis zum Zeitpunkt der Erlassung eines Zahlungsauftrages nicht beigebracht worden ist.«

**Modell:** `mehrbetrag` folgt der Rechtsprechung und fragt, ob die Gebühr vor dem Zahlungsauftrag entrichtet wurde; bei verspäteter Zahlung vor dem
Zahlungsauftrag liefert sie 0, obwohl `fristgerechtGezahlt` dann `nein` sagt. Die ältere Fassung, zu der die Entscheidung ergangen
ist (`NOR40041457`), sah „einen Mehrbetrag von 50% des ausstehenden Betrages“ vor, höchstens 290 Euro, und kannte die
Zehn-Tage-Regel schon; zur heutigen Fassung wurde keine Entscheidung gefunden.

## Nicht modelliert

* Die Zusammenrechnung mehrerer Mehrbeträge; § 7 (wer zahlt) steht im Modul `Zahlungspflicht`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ Art. 1 31 GGG | `ggg31_fristgerechte_zahlung_befreit`, `ggg31_vor_zahlungsauftrag_bezahlt_befreit`, `ggg31_einziehung_ohne_ueberreichung`, `ggg31_verfahrenshilfeanwalt_haftet_nie`

namespace AustrianLawLean.GGG.Mehrbetrag

open AustrianLawLean.Grundlagen AustrianLawLean.GGG.TarifBetraege
open AustrianLawLean.Grundlagen.Fristende AustrianLawLean.Grundlagen.Wertung

/-- § 31 Abs 1 und Anmerkung: 23, ab 1. April 2025 28, ab 1. August 2026 30 Euro. -/
def mehrbetragBetrag : Betrag := ⟨2300, 2800, 3000⟩

/-- Die Zahlung nach § 31 Abs 3: am Tag `veranlasst` auf das Konto des Gerichts veranlasst, am Tag `eingegangen` eingelangt
    (`none`: nicht eingelangt). -/
structure Zahlung where
  veranlasst : Datum
  eingegangen : Option Datum
  deriving DecidableEq, Repr

/-- § 31 Abs 3: veranlasst spätestens am Tag der Überreichung und eingelangt binnen zehn Tagen nach Fälligkeit.
    @key 10002667/art1p31/abs3 -/
def fristgerechtGezahlt (z : Zahlung) (ueberreicht faellig : Datum) : Wertung :=
  if ¬ Datum.le z.veranlasst ueberreicht then .nein
  else match z.eingegangen with
    | none => .nein
    | some e => rechtzeitigAvgOderArt5 (Datum.plusTage faellig 10) e

/-- Die Ursache des Mehrbetrags nach § 31 Abs 1. -/
inductive Ausfall where
  /-- Die Gebühr wurde nicht oder nicht vollständig beigebracht. -/
  | nichtBeigebracht
  /-- Eine Einziehung nach § 4 Abs 3 bis 5 ist am Tag `gescheitert` erfolglos geblieben; `eintragung`: bei Eintragungsgebühren
      nach TP 9 lit b der Tag der Eintragung, sonst `none`. -/
  | einziehungErfolglos (eintragung : Option Datum) (gescheitert : Datum)
  | keiner
  deriving DecidableEq, Repr

/-- § 31 Abs 5: die Einziehung einer Eintragungsgebühr ist erst später als drei Monate nach der Eintragung gescheitert.
    @key 10002667/art1p31/abs5/satz1 -/
def spaeterAlsDreiMonate (eintragung : Option Datum) (gescheitert : Datum) : Bool :=
  match eintragung with
  | some e => Datum.lt (Datum.plusMonate e 3) gescheitert
  | none => false

/-- § 31 Abs 3 und die Rechtsprechung zum Zahlungsauftrag: der Mehrbetrag, wenn ein Fall des Abs 1 vorliegt. -/
def nachZahlung (befreit3 bezahltVorZahlungsauftrag : Wertung) (tag : Datum) : Option Nat :=
  match befreit3, bezahltVorZahlungsauftrag with
  | .ja, _ => some 0
  | _, .ja => some 0
  | .nein, .nein => mehrbetragBetrag.am tag
  | _, _ => none

/-- § 31 Abs 1, 3 und 5, mit der Rechtsprechung des VwGH zum Zahlungsauftrag: der Mehrbetrag neben der fehlenden Gebühr.
    `mitUeberreichung` (der Anspruch entsteht mit der Überreichung der Eingabe, § 2 Z 1 lit a bis c, e, h, j, Z 2 und 7) zählt nur,
    wenn die Gebühr nicht beigebracht wurde; eine erfolglose Einziehung zählt auch ohne. `befreit3` ist das Ergebnis von
    `fristgerechtGezahlt`, `bezahltVorZahlungsauftrag` sagt, ob die Gebühr entrichtet war, als der Zahlungsauftrag erlassen wurde
    (dann nach dem VwGH kein Mehrbetrag, auch wenn verspätet gezahlt wurde). Ohne Mehrbetrag 0; ist eine der beiden
    Voraussetzungen offen und keine erfüllt, keine Antwort.
    @key 10002667/art1p31/abs1, art1p31/abs5/satz2 -/
def mehrbetrag (mitUeberreichung : Bool) (a : Ausfall) (befreit3 bezahltVorZahlungsauftrag : Wertung) (tag : Datum) :
    Option Nat :=
  if Datum.lt tag beginn then none
  else match a with
    | .keiner => some 0
    | .nichtBeigebracht => if mitUeberreichung then nachZahlung befreit3 bezahltVorZahlungsauftrag tag else some 0
    | .einziehungErfolglos e g =>
      if spaeterAlsDreiMonate e g then some 0 else nachZahlung befreit3 bezahltVorZahlungsauftrag tag

/-- Die Person, um deren Haftung es geht. -/
structure Vertreter where
  /-- Bevollmächtigte oder gesetzliche Vertreter. -/
  vertritt : Bool
  /-- Hat den Schriftsatz verfasst oder überreicht. -/
  verfasstOderUeberreicht : Bool
  /-- Nach § 64 Abs 1 Z 3 ZPO beigegebener Rechtsanwalt. -/
  verfahrenshilfeAnwalt : Bool
  deriving DecidableEq, Repr

/-- § 31 Abs 2: Haftung als Bürge und Zahler.
    @key 10002667/art1p31/abs2/satz1, art1p31/abs2/satz2 -/
def haftetAlsBuerge (v : Vertreter) : Bool :=
  v.vertritt && v.verfasstOderUeberreicht && !v.verfahrenshilfeAnwalt

/-- § 31 Abs 4: Die Vorschreibungsbehörde kann absehen, wenn dem Zahlungspflichtigen nicht zugemutet werden konnte, bis zur
    Entscheidung über den (in der Folge abgewiesenen) Verfahrenshilfeantrag zuzuwarten, und der Antrag nicht von vornherein
    unberechtigt war. `ja` heißt: Absehen ist zulässig (Ermessen), nicht: Es muss abgesehen werden.
    @key 10002667/art1p31/abs4 -/
def absehenZulaessig (antragAbgewiesen : Bool) (zuwartenUnzumutbar nichtVonVornhereinUnberechtigt : Wertung) : Wertung :=
  if ¬ antragAbgewiesen then .nein
  else match zuwartenUnzumutbar, nichtVonVornhereinUnberechtigt with
    | .nein, _ => .nein
    | _, .nein => .nein
    | .ja, .ja => .ja
    | _, _ => .offen

theorem ggg31_fristgerechte_zahlung_befreit (m : Bool) (a : Ausfall) (v : Wertung) (tag : Datum)
    (h : Datum.lt tag beginn = false) : mehrbetrag m a .ja v tag = some 0 := by
  cases a <;> simp [mehrbetrag, nachZahlung, h]

theorem ggg31_vor_zahlungsauftrag_bezahlt_befreit (m : Bool) (a : Ausfall) (b : Wertung) (tag : Datum)
    (h : Datum.lt tag beginn = false) : mehrbetrag m a b .ja tag = some 0 := by
  cases a <;> cases b <;> simp [mehrbetrag, nachZahlung, h]

/-- Eine erfolglose Einziehung löst den Mehrbetrag unabhängig davon aus, ob eine Eingabe überreicht wurde. -/
theorem ggg31_einziehung_ohne_ueberreichung (m n : Bool) (e : Option Datum) (g : Datum) (b c : Wertung) (tag : Datum) :
    mehrbetrag m (.einziehungErfolglos e g) b c tag = mehrbetrag n (.einziehungErfolglos e g) b c tag := rfl

theorem ggg31_verfahrenshilfeanwalt_haftet_nie (a b : Bool) : haftetAlsBuerge ⟨a, b, true⟩ = false := by
  cases a <;> cases b <;> rfl

example : mehrbetrag true .nichtBeigebracht .nein .nein ⟨2023, 8, 1⟩ = some 2300 := by decide
example : mehrbetrag true .nichtBeigebracht .nein .nein ⟨2025, 4, 1⟩ = some 2800 := by decide
example : mehrbetrag true .nichtBeigebracht .nein .nein ⟨2026, 12, 24⟩ = some 3000 := by decide
example : mehrbetrag true .nichtBeigebracht .nein .nein ⟨2023, 7, 31⟩ = none := by decide
example : mehrbetrag true .nichtBeigebracht .offen .nein ⟨2026, 12, 24⟩ = none := by decide
example : mehrbetrag false .nichtBeigebracht .nein .nein ⟨2026, 12, 24⟩ = some 0 := by decide
example : mehrbetrag true .nichtBeigebracht .nein .ja ⟨2026, 12, 24⟩ = some 0 := by decide
example : mehrbetrag true .nichtBeigebracht .nein .offen ⟨2026, 12, 24⟩ = none := by decide
example : mehrbetrag true .nichtBeigebracht .offen .ja ⟨2026, 12, 24⟩ = some 0 := by decide
example : mehrbetrag true .keiner .nein .nein ⟨2026, 12, 24⟩ = some 0 := by decide
/-- Eintragungsgebühr ohne Überreichung: binnen drei Monaten Mehrbetrag, am Monatstag noch, danach nicht. -/
example : mehrbetrag false (.einziehungErfolglos (some ⟨2026, 9, 10⟩) ⟨2026, 9, 20⟩) .nein .nein ⟨2026, 12, 24⟩ = some 3000 := by decide
example : mehrbetrag false (.einziehungErfolglos (some ⟨2026, 9, 10⟩) ⟨2026, 12, 10⟩) .nein .nein ⟨2026, 12, 24⟩ = some 3000 := by decide
example : mehrbetrag false (.einziehungErfolglos (some ⟨2026, 9, 10⟩) ⟨2026, 12, 11⟩) .nein .nein ⟨2026, 12, 24⟩ = some 0 := by decide
example : mehrbetrag true (.einziehungErfolglos none ⟨2026, 12, 11⟩) .nein .nein ⟨2026, 12, 24⟩ = some 3000 := by decide
example : fristgerechtGezahlt ⟨⟨2026, 9, 1⟩, some ⟨2026, 9, 11⟩⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = .ja := by decide
example : fristgerechtGezahlt ⟨⟨2026, 9, 2⟩, some ⟨2026, 9, 11⟩⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = .nein := by decide
example : fristgerechtGezahlt ⟨⟨2026, 9, 1⟩, none⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = .nein := by decide
/-- 3. 9. 2026 + 10 Tage ist Sonntag, 13. 9.: Fristende Montag, 14. 9. -/
example : fristgerechtGezahlt ⟨⟨2026, 9, 3⟩, some ⟨2026, 9, 14⟩⟩ ⟨2026, 9, 3⟩ ⟨2026, 9, 3⟩ = .ja := by decide
example : fristgerechtGezahlt ⟨⟨2026, 9, 3⟩, some ⟨2026, 9, 15⟩⟩ ⟨2026, 9, 3⟩ ⟨2026, 9, 3⟩ = .nein := by decide
example : haftetAlsBuerge ⟨true, true, false⟩ = true := by decide
example : haftetAlsBuerge ⟨false, true, false⟩ = false := by decide
example : haftetAlsBuerge ⟨true, false, false⟩ = false := by decide
example : absehenZulaessig true .ja .ja = .ja := by decide
example : absehenZulaessig false .ja .ja = .nein := by decide
example : absehenZulaessig true .nein .ja = .nein := by decide
example : absehenZulaessig true .ja .nein = .nein := by decide
example : absehenZulaessig true .offen .ja = .offen := by decide

/-! ### Grenzfälle -/

example : fristgerechtGezahlt ⟨⟨2026, 9, 1⟩, some ⟨2026, 9, 12⟩⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = .nein := by decide
example : fristgerechtGezahlt ⟨⟨2026, 3, 24⟩, some ⟨2026, 4, 7⟩⟩ ⟨2026, 3, 24⟩ ⟨2026, 3, 24⟩ = .offen := by decide
/-- Fällig am 14. 12. 2026: Der zehnte Tag ist der 24. Dezember. -/
example : fristgerechtGezahlt ⟨⟨2026, 12, 1⟩, some ⟨2026, 12, 24⟩⟩ ⟨2026, 12, 14⟩ ⟨2026, 12, 14⟩ = .ja := by decide
example : fristgerechtGezahlt ⟨⟨2026, 12, 1⟩, some ⟨2026, 12, 28⟩⟩ ⟨2026, 12, 14⟩ ⟨2026, 12, 14⟩ = .offen := by decide
example : fristgerechtGezahlt ⟨⟨2026, 12, 1⟩, some ⟨2026, 12, 29⟩⟩ ⟨2026, 12, 14⟩ ⟨2026, 12, 14⟩ = .nein := by decide

end AustrianLawLean.GGG.Mehrbetrag
