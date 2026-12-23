import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Vollendung

/-!
# Tiroler Landes-Feuerwehrgesetz 2001: Mindeststärke, Altersgrenzen, Wahl der Organe und Dauer ihres Amtes

Fassung: RIS, Tiroler Landesrecht, geltende Fassung am 13. Dezember 2026 (Gesetzesnummer 20000132, Landes-Feuerwehrgesetz 2001, LFG 2001,
zuletzt geändert durch LGBl. Nr. 85/2023). Dokumentnummern je Bestimmung in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 2 Abs 2** (`LTI40048026`): „Eine Freiwillige Feuerwehr kann nur gebildet werden, wenn eine Mindeststärke von einer Löschgruppe (zehn
  Mitglieder) mit doppelter Besetzung erreicht wird. Abweichend hievon kann die Bildung einer Freiwilligen Feuerwehr mit nur einer
  Löschgruppe dann erfolgen, wenn durch entsprechende Ausrüstung dieser Löschgruppe die Erfüllung der Aufgaben nach § 1 Abs. 1
  sichergestellt ist.“
* **§ 4 Abs 1** (`LTI40048028`): „Der Kommandant, sein Stellvertreter, der Kassier und der Schriftführer werden in der Hauptversammlung
  von den aktiven Mitgliedern und den Mitgliedern außer Dienst der Freiwilligen Feuerwehr unter dem Vorsitz des Bürgermeisters in
  getrennten Wahlgängen auf die Dauer von fünf Jahren gewählt. Sie bleiben bis zur Neuwahl im Amt. Die Wiederwahl ist zulässig.“
* **§ 4 Abs 2** (`LTI40048028`): „Zum Kommandanten und zu seinem Stellvertreter dürfen nur aktive Mitglieder der Freiwilligen Feuerwehr
  gewählt werden, die zum Gemeinderat einer Gemeinde wählbar sind, in der die Freiwillige Feuerwehr ihren Sitz hat oder deren
  Gemeindegebiet unmittelbar an diese Gemeinde angrenzt, seit mindestens fünf Jahren im aktiven Feuerwehrdienst stehen und die
  Gruppenkommandantenausbildung mit Erfolg abgeschlossen haben. Der Kommandant und sein Stellvertreter haben innerhalb eines Jahres
  nach der Wahl den erfolgreichen Abschluss der Kommandantenausbildung nachzuweisen.“
* **§ 4 Abs 3 Satz 1** (`LTI40048028`): „Zum Kassier und zum Schriftführer dürfen nur aktive Mitglieder einer Freiwilligen Feuerwehr
  gewählt werden, die spätestens am Tag der Wahl das 18. Lebensjahr vollendet haben, nicht nach § 9 Abs. 3 der Tiroler
  Gemeindewahlordnung 1994, LGBl. Nr. 88/1994, in der jeweils geltenden Fassung, von der Wählbarkeit ausgeschlossen sind und mit dem
  Feuerwehrwesen hinlänglich vertraut sind.“
* **§ 4 Abs 6 Satz 4** (`LTI40048028`): „Der Bürgermeister hat binnen vier Wochen nach dem Eintritt der Rechtskraft des Enthebungsbescheides
  die Hauptversammlung zur Neuwahl für den Rest der fünfjährigen Funktionsperiode einzuberufen.“
* **§ 4 Abs 8** (`LTI40048028`): „Scheidet der Kommandant, sein Stellvertreter, der Kassier oder der Schriftführer aus einem anderen als dem
  im Abs. 6 genannten Grund vorzeitig aus dem Amt, so ist innerhalb von drei Monaten für den Rest der fünfjährigen Funktionsperiode eine
  Neuwahl durchzuführen.“
* **§ 5 Abs 3 lit a** (`LTI40048029`): „Zu Mitgliedern einer Pflichtfeuerwehr dürfen nicht bestellt werden: a) Personen, die das 18.
  Lebensjahr noch nicht vollendet, und solche, die das 60. Lebensjahr überschritten haben;“
* **§ 6 Abs 1** (`LTI40048030`): „In Gemeinden mit mehr als 50.000 Einwohnern ist eine Berufsfeuerwehr zu errichten.“
* **§ 17 Abs 1 und 2** (`LTI40048036`): „(1) Der aktive Dienst eines Mitgliedes einer Feuerwehr endet jedenfalls mit dem Ablauf des Jahres, in
  dem es das 65. Lebensjahr vollendet. Ein Mitglied einer Freiwilligen Feuerwehr ist mit diesem Zeitpunkt der Reserve zuzuordnen, sofern es
  nicht auf eigenes Ansuchen außer Dienst zu stellen ist. Die Zugehörigkeit zur Reserve endet jedenfalls mit Ablauf von fünf Jahren ab
  Eintritt in die Reserve. […] (2) Das Amt eines gewählten oder bestellten Organs einer Feuerwehr oder eines Feuerwehrverbandes endet
  jedenfalls mit dem Ablauf des Jahres, in dem der Organwalter das 65. Lebensjahr vollendet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "LFG 2001 §26" --gericht Vwgh` und `--gericht Justiz` (je 0 Treffer) und `ris.py judikatur --suchworte "Feuerwehrgesetz Aufnahme Mitglied" --gericht Vwgh` (0 Treffer). Ein Rechtssatz zu §§ 2, 4, 5, 6 oder 17 LFG 2001 wurde nicht gefunden. Dieses Modul trifft keine Rechtsprechungsaussage. Am 22. Dezember 2026 zusätzlich beim VwGH mit den Suchworten ‚Freiwillige Feuerwehr Mitglied Ausschluss‘ und ‚Freiwillige Feuerwehr Aufnahme‘ gesucht: keine Treffer.

## Befunde

* **Die Altersgrenze wirkt erst zum 31. Dezember (`aktivdienst_jahresende`, `aktivdienst_erster_jaenner`):** Wer das 65. Lebensjahr in einem Jahr vollendet, bleibt bis zum Ablauf dieses
  Jahres im aktiven Dienst („jedenfalls“; frühere andere Gründe sind nicht modelliert). In welchem Jahr jemand, der am 1. Jänner geboren ist, das Lebensjahr vollendet, hängt an der Lesart (VwGH 95/08/0240 oder 84/03/0354, `Grundlagen/Vollendung.lean`):
  geboren am 1. Jänner 1962 ist es 2026 oder 2027 (`offen` im Jahr 2027); Reserve (`reserve_beispiel`) und Amtsende (`amtsende_beispiel`) folgen derselben Lesart.
* **Das Amt endet mit der Neuwahl, spätestens mit der Altersgrenze (`amtsende_frueher`, `amtsende_beispiel`):** Die fünf Jahre beenden es nicht, denn die Gewählten „bleiben bis zur Neuwahl im Amt“; ein Kommandant kurz vor der Altersgrenze
  scheidet mit dem Jahr des 65. Lebensjahres aus (§ 17 Abs 2).
* **Mindeststärke (`mindeststaerke_monoton`):** Zwanzig Mitglieder erfüllen sie immer, zehn bis neunzehn nur bei entsprechender Ausrüstung (Wertung); weniger als zehn nie. Das ist eine notwendige Bedingung der Bildung, nicht schon die Bildung. „Mit doppelter
  Besetzung“ ist als Verdoppelung der Löschgruppe von zehn auf zwanzig Mitglieder gelesen (**Lesart**).
* **Pflichtfeuerwehr (`pflichtalter_grenzen`):** Das 60. Lebensjahr „überschritten“ hat nach der hier gewählten **Lesart**, wer den 60. Geburtstag hinter sich hat (ab dem Tag nach dem 60. Geburtstag);
  der Wortlaut nennt den Tag nicht, und für das Wort „überschritten“ fand sich keine Rechtsprechung.

**Geltung:** §§ 2, 4, 5, 6 und 17 gelten in dieser Fassung seit 20. August 2022; für frühere Sachverhalte antwortet das Modell nicht (`giltAb`).

**Annahmen:** Das Alter wird nach § 903 Satz 1 ABGB mit dem Beginn des Geburtstags vollendet (wo eine Regel an das Jahr der Vollendung anknüpft, sind beide Lesarten gerechnet); Tatsachen (Ausbildung, Wählbarkeit) sind Eingaben.

## Nicht modelliert

* § 1 (Aufgaben), § 2 Abs 1, 3 bis 5, § 3 (Leitung), § 4 Abs 2 außer der Wählbarkeit nach Satz 1 (`KommandantKandidat.waehlbar`), § 4 Abs 3 außer dem Alter nach Satz 1 (`kassierAlterErfuellt`), Abs 4 (Wahlvorschläge, Stichwahl), Abs 5 bis 7 (Bestätigung, Enthebung, Dienststellungen; modelliert ist nur die Einberufungsfrist des Abs 6 Satz 4), § 4a (Feuerwehrausschuss),
  § 5 Abs 1, 2, 3 lit b bis e und 4 (beim Pflichtalter ist die Lesart von „überschritten“ gewählt, die engere nicht gerechnet), §§ 7 bis 16, 18 bis 22, § 24a, §§ 25, 27, 29 bis 31.
* Die Gesamtfassung des LFG 2001 (Stand 13. Dezember 2026) enthält keine Übergangsbestimmungen.
* Die Wählbarkeit zum Gemeinderat (Tiroler Gemeindewahlordnung 1994); was „hinlänglich vertraut“ heißt (hier Parameter).
* Der Wortlaut der Reserve nach „Nähere Bestimmungen […] in der Satzung“ (§ 17 Abs 1 Satz 4).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 4, 5, 6, 17 LFG 2001 | `aktivdienst_jahresende`, `aktivdienst_erster_jaenner`, `amtsende_frueher`, `mindeststaerke_monoton`

namespace AustrianLawLean.TirLFG.Mitglieder

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Vollendung

/-- Beginn der Geltung der modellierten Fassung (Landes-Feuerwehrgesetz 2001 §§ 2, 4, 5, 6 und 17, Fassung seit 20. August 2022). Für Sachverhalte davor antwortet das Modell nicht. -/
def giltAb : Datum := ⟨2022, 8, 20⟩

/-! ## § 2 Abs 2: Mindeststärke -/

/-- § 2 Abs 2: Ist die Mindeststärke erfüllt, ohne die eine Freiwillige Feuerwehr nicht gebildet werden kann („kann nur gebildet werden, wenn“)? Ein `ja` heißt nur, dass diese notwendige Bedingung erfüllt ist, nicht, dass die Feuerwehr gebildet wird
    (Abs 1 und 3). **Lesart:** „Mindeststärke von einer Löschgruppe (zehn Mitglieder) mit doppelter Besetzung“ sind zwanzig Mitglieder; mit nur einer Löschgruppe (zehn bis neunzehn Mitglieder) genügt es, „wenn durch entsprechende
    Ausrüstung […] die Erfüllung der Aufgaben nach § 1 Abs. 1 sichergestellt ist“ (Wertung `ausruestungSichert`). -/
def mindeststaerkeErfuellt (mitglieder : Nat) (ausruestungSichert : Wertung) : Wertung :=
  if 20 ≤ mitglieder then .ja else if 10 ≤ mitglieder then ausruestungSichert else .nein

/-- Befund: Mehr Mitglieder erfüllen die Mindeststärke nie weniger, und die Ausrüstungswertung wirkt monoton. -/
theorem mindeststaerke_monoton (m n : Nat) (w w' : Wertung) (hmn : m ≤ n) (hw : Wertung.Verfeinert w w') :
    mindeststaerkeErfuellt m w = .ja → mindeststaerkeErfuellt n w' = .ja := by
  unfold mindeststaerkeErfuellt
  intro h
  by_cases h20 : 20 ≤ m
  · have : 20 ≤ n := by omega
    simp [this]
  · by_cases h10 : 10 ≤ m
    · simp only [h20, h10, ite_true, ite_false] at h
      by_cases h20' : 20 ≤ n
      · simp [h20']
      · have h10' : 10 ≤ n := by omega
        simp only [h20', h10', ite_true, ite_false]
        cases hw with
        | inl hw => rw [hw] at h; cases h
        | inr hw => rw [← hw]; exact h
    · simp [h20, h10] at h

example := mindeststaerke_monoton 15 20 .offen .ja (by decide) (by decide)

/-- Beispiel (beide Seiten beider Grenzen): neunzehn Mitglieder mit gesicherter Ausrüstung genügen (`ja`), zwanzig immer; neun nie; zehn mit offener Ausrüstungswertung `offen`. -/
theorem mindeststaerke_beispiele :
    mindeststaerkeErfuellt 19 .ja = .ja ∧ mindeststaerkeErfuellt 19 .nein = .nein ∧ mindeststaerkeErfuellt 20 .nein = .ja ∧
    mindeststaerkeErfuellt 9 .ja = .nein ∧ mindeststaerkeErfuellt 10 .offen = .offen := by
  decide

/-! ## § 6 Abs 1: Berufsfeuerwehr -/

/-- § 6 Abs 1: „In Gemeinden mit mehr als 50.000 Einwohnern ist eine Berufsfeuerwehr zu errichten.“ -/
def berufsfeuerwehrNoetig (einwohner : Nat) : Bool := decide (50000 < einwohner)

/-- Beispiel (beide Seiten): 50 000 Einwohner genügen nicht, 50 001 schon. -/
theorem berufsfeuerwehr_grenze : berufsfeuerwehrNoetig 50000 = false ∧ berufsfeuerwehrNoetig 50001 = true := by
  decide

/-! ## § 5 Abs 3 lit a: Alter der Pflichtfeuerwehr -/

/-- § 5 Abs 3 lit a: Alter für die Bestellung zur Pflichtfeuerwehr: das 18. Lebensjahr vollendet und das 60. „nicht überschritten“. **Lesart:** „überschritten“
    hat, wer den 60. Geburtstag hinter sich hat (`Datum.vollendetNachAblauf`: ab dem Tag nach dem 60. Geburtstag). -/
def pflichtalterErfuellt (geburt stichtag : Datum) : Wertung :=
  if Datum.lt stichtag giltAb then .offen
  else .ofBool (Datum.vollendetAmAnfang geburt stichtag 18 && !Datum.vollendetNachAblauf geburt stichtag 60)

/-- Beispiel (beide Seiten beider Grenzen): Geboren am 10. März 1966 ist man am 10. März 2026 (60. Geburtstag) noch bestellbar, am 11. März 2026 nicht mehr;
    geboren am 15. Juni 2008 ist man am 14. Juni 2026 noch zu jung und am 15. Juni 2026 (18. Geburtstag) bestellbar. -/
theorem pflichtalter_grenzen :
    pflichtalterErfuellt ⟨1966, 3, 10⟩ ⟨2026, 3, 10⟩ = .ja ∧ pflichtalterErfuellt ⟨1966, 3, 10⟩ ⟨2026, 3, 11⟩ = .nein ∧
    pflichtalterErfuellt ⟨2008, 6, 15⟩ ⟨2026, 6, 14⟩ = .nein ∧ pflichtalterErfuellt ⟨2008, 6, 15⟩ ⟨2026, 6, 15⟩ = .ja ∧
    pflichtalterErfuellt ⟨1990, 6, 15⟩ ⟨2022, 8, 19⟩ = .offen ∧ pflichtalterErfuellt ⟨1990, 6, 15⟩ ⟨2022, 8, 20⟩ = .ja := by
  decide

/-! ## § 17: Altersgrenze -/

/-- § 17 Abs 1 Satz 1 und Abs 2: letzter Tag des aktiven Dienstes und des Amtes nach der Lesart `l`: der 31. Dezember des Jahres, in dem das 65. Lebensjahr vollendet wird. -/
def aktivdienstLetzterTagMit (l : Lesart) (geburt : Datum) : Datum := ⟨(Vollendung.tag l geburt 65).jahr, 12, 31⟩

/-- Der letzte Tag, wenn beide Lesarten der Vollendung dasselbe Jahr ergeben; für am 1. Jänner Geborene `none` (zwei verschiedene Jahre). -/
def aktivdienstLetzterTag (geburt : Datum) : Option Datum := eindeutig (fun l => aktivdienstLetzterTagMit l geburt)

/-- Ist das Mitglied am `stichtag` noch im aktiven Dienst (Altersgrenze)? `offen`, wenn die Lesarten der Vollendung verschieden ausgehen. -/
def imAktivdienst (geburt stichtag : Datum) : Wertung :=
  if Datum.lt stichtag giltAb then .offen else einig (fun l => Datum.le stichtag (aktivdienstLetzterTagMit l geburt))

/-- Befund: Der aktive Dienst dauert je Lesart bis zum Ende des Jahres der Vollendung des 65. Lebensjahres: für jeden gültigen Stichtag genau dann, wenn dessen Jahr
    höchstens dieses Jahr ist. -/
theorem aktivdienst_jahresende (l : Lesart) (geburt stichtag : Datum) (h : stichtag.gueltig = true) :
    Datum.le stichtag (aktivdienstLetzterTagMit l geburt) = true ↔ stichtag.jahr ≤ (Vollendung.tag l geburt 65).jahr := by
  have h31 := Datum.tag_le_31 stichtag h
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  unfold aktivdienstLetzterTagMit Datum.le
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

example := aktivdienst_jahresende .ablaufVortag ⟨1962, 6, 1⟩ ⟨2027, 12, 31⟩ (by decide)

/-- Beispiel (beide Seiten): Wer am 1. Juni 1962 geboren ist, ist am 31. Dezember 2027 noch im aktiven Dienst, am 1. Jänner 2028 nicht mehr. -/
theorem aktivdienst_grenze :
    imAktivdienst ⟨1962, 6, 1⟩ ⟨2027, 12, 31⟩ = .ja ∧ imAktivdienst ⟨1962, 6, 1⟩ ⟨2028, 1, 1⟩ = .nein := by
  decide

/-- Trennung: Wer am 1. Jänner 1962 geboren ist, scheidet nach VwGH 95/08/0240 mit 31. Dezember 2026, nach 84/03/0354 erst mit 31. Dezember 2027 aus; im Jahr 2027 ist die Frage `offen`.
    Wer am 2. Jänner 1962 geboren ist, scheidet nach beiden mit 31. Dezember 2027 aus. -/
theorem aktivdienst_erster_jaenner :
    aktivdienstLetzterTagMit .ablaufVortag ⟨1962, 1, 1⟩ = ⟨2026, 12, 31⟩ ∧ aktivdienstLetzterTagMit .geburtstag ⟨1962, 1, 1⟩ = ⟨2027, 12, 31⟩ ∧
    aktivdienstLetzterTag ⟨1962, 1, 1⟩ = none ∧ aktivdienstLetzterTag ⟨1962, 1, 2⟩ = some ⟨2027, 12, 31⟩ ∧
    imAktivdienst ⟨1962, 1, 1⟩ ⟨2026, 12, 31⟩ = .ja ∧ imAktivdienst ⟨1962, 1, 1⟩ ⟨2027, 1, 1⟩ = .offen ∧ imAktivdienst ⟨1962, 1, 1⟩ ⟨2028, 1, 1⟩ = .nein ∧
    imAktivdienst ⟨1962, 1, 2⟩ ⟨2027, 1, 1⟩ = .ja ∧ imAktivdienst ⟨1980, 6, 1⟩ ⟨2022, 8, 19⟩ = .offen := by
  decide +kernel

/-- § 17 Abs 1 Satz 3: Letzter Tag der Reserve nach der Lesart `l`: Die Zugehörigkeit endet „mit Ablauf von fünf Jahren ab Eintritt in die Reserve“. **Lesart:** Eintritt am 1. Jänner nach dem
    Ende des aktiven Dienstes, Ende am 31. Dezember fünf Jahre später. -/
def reserveLetzterTagMit (l : Lesart) (geburt : Datum) : Datum := ⟨(Vollendung.tag l geburt 65).jahr + 5, 12, 31⟩

/-- Der letzte Tag der Reserve, wenn beide Lesarten der Vollendung ihn gleich ergeben. -/
def reserveLetzterTag (geburt : Datum) : Option Datum := eindeutig (fun l => reserveLetzterTagMit l geburt)

/-- Beispiel (beide Seiten des 1. Jänner): Wer am 1. Juni 1962 geboren ist, gehört bis zum 31. Dezember 2032 der Reserve an; für den 1. Jänner 1962 ist es `none`, für den 2. Jänner 1962 wieder der 31. Dezember 2032. -/
theorem reserve_beispiel :
    reserveLetzterTag ⟨1962, 6, 1⟩ = some ⟨2032, 12, 31⟩ ∧ reserveLetzterTag ⟨1962, 1, 1⟩ = none ∧ reserveLetzterTag ⟨1962, 1, 2⟩ = some ⟨2032, 12, 31⟩ := by
  decide +kernel

/-! ## § 4: Wahl und Amtsdauer -/

/-- § 4 Abs 3 Satz 1: Kassier und Schriftführer müssen „spätestens am Tag der Wahl das 18. Lebensjahr vollendet“ haben. -/
def kassierAlterErfuellt (geburt wahltag : Datum) : Wertung :=
  if Datum.lt wahltag giltAb then .offen else .ofBool (Datum.vollendetAmAnfang geburt wahltag 18)

/-- Beispiel (beide Seiten): Wer am 15. Juni 2008 geboren ist, ist am 14. Juni 2026 noch nicht, am 15. Juni 2026 (18. Geburtstag) als Kassier oder Schriftführer wählbar. -/
theorem kassier_alter_grenze :
    kassierAlterErfuellt ⟨2008, 6, 15⟩ ⟨2026, 6, 14⟩ = .nein ∧ kassierAlterErfuellt ⟨2008, 6, 15⟩ ⟨2026, 6, 15⟩ = .ja ∧
    kassierAlterErfuellt ⟨1990, 6, 15⟩ ⟨2022, 8, 19⟩ = .offen := by
  decide

/-- § 4 Abs 2 Satz 1: Wählbar zum Kommandanten: aktives Mitglied, Wählbarkeit zum Gemeinderat, mindestens fünf Jahre im aktiven Dienst, Gruppenkommandantenausbildung
    (alles Tatsachen, Pflichtfelder). -/
structure KommandantKandidat where
  /-- Aktives Mitglied der Freiwilligen Feuerwehr. -/
  aktiv : Bool
  /-- Zum Gemeinderat einer Gemeinde wählbar, in der die Feuerwehr ihren Sitz hat oder die an diese angrenzt. -/
  gemeinderatWaehlbar : Bool
  /-- Volle Jahre im aktiven Feuerwehrdienst. -/
  aktiveDienstjahre : Nat
  /-- Gruppenkommandantenausbildung mit Erfolg abgeschlossen. -/
  gruppenkommandantenAusbildung : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 2: Alle Voraussetzungen der Wählbarkeit zum Kommandanten. -/
def KommandantKandidat.waehlbar (k : KommandantKandidat) : Bool :=
  k.aktiv && k.gemeinderatWaehlbar && decide (5 ≤ k.aktiveDienstjahre) && k.gruppenkommandantenAusbildung

/-- Beispiel (beide Seiten der Fünfjahresgrenze): Mit vier Jahren im aktiven Dienst nicht wählbar, mit fünf wählbar. -/
theorem kommandant_dienstjahre :
    (KommandantKandidat.waehlbar ⟨true, true, 4, true⟩) = false ∧ (KommandantKandidat.waehlbar ⟨true, true, 5, true⟩) = true := by
  decide

/-- § 4 Abs 1 und § 17 Abs 2: Letzter Tag des Amtes nach der Lesart `l`. Gewählt wird auf fünf Jahre, die Gewählten „bleiben bis zur Neuwahl im Amt“ (Satz 2): Nicht der Ablauf der fünf Jahre beendet das Amt, sondern die Neuwahl (`neuwahl`), spätestens aber das Ende des Jahres
    des 65. Lebensjahres („jedenfalls“). **Lesart:** Der Tag der Neuwahl ist der letzte Tag. Enthebung und vorzeitiges Ausscheiden (Abs 6 und 8) sind nicht modelliert. -/
def amtsendeMit (l : Lesart) (geburt neuwahl : Datum) : Datum :=
  if Datum.le neuwahl (aktivdienstLetzterTagMit l geburt) then neuwahl else aktivdienstLetzterTagMit l geburt

/-- Das Ende des Amtes, wenn beide Lesarten der Vollendung es gleich ergeben (etwa stets, wenn die Neuwahl vor beiden Altersgrenzen liegt). -/
def amtsende (geburt neuwahl : Datum) : Option Datum :=
  if Datum.lt neuwahl giltAb then none else eindeutig (fun l => amtsendeMit l geburt neuwahl)

/-- Hilfssatz: Ist `a` nicht vor oder gleich `b`, dann ist `b` vor oder gleich `a` (Totalität der kalendarischen Ordnung). -/
theorem le_total_datum (a b : Datum) (h : Datum.le a b = false) : Datum.le b a = true := by
  unfold Datum.le at h ⊢
  simp only [Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_iff_eq, Bool.or_eq_true, Bool.and_eq_true,
    decide_eq_true_eq, beq_eq_false_iff_ne, ne_eq] at h ⊢
  omega

/-- Befund: Das Amt endet je Lesart nie nach der Altersgrenze und nie nach der Neuwahl, und zwar genau mit dem früheren der beiden Tage. -/
theorem amtsende_frueher (l : Lesart) (geburt neuwahl : Datum) :
    Datum.le (amtsendeMit l geburt neuwahl) (aktivdienstLetzterTagMit l geburt) = true ∧ Datum.le (amtsendeMit l geburt neuwahl) neuwahl = true ∧
    (amtsendeMit l geburt neuwahl = neuwahl ∨ amtsendeMit l geburt neuwahl = aktivdienstLetzterTagMit l geburt) := by
  unfold amtsendeMit
  split
  · rename_i h
    exact ⟨h, by unfold Datum.le; simp, Or.inl rfl⟩
  · rename_i h
    have hf : Datum.le neuwahl (aktivdienstLetzterTagMit l geburt) = false := by
      revert h; cases Datum.le neuwahl (aktivdienstLetzterTagMit l geburt) <;> simp
    exact ⟨by unfold Datum.le; simp, le_total_datum _ _ hf, Or.inr rfl⟩

example := amtsende_frueher .geburtstag ⟨1962, 6, 1⟩ ⟨2029, 3, 1⟩

/-- Beispiel: Wer am 1. Juni 1962 geboren ist, scheidet am 31. Dezember 2027 aus dem Amt, auch wenn erst 2031 neu gewählt wird; wer 1980 geboren ist, bleibt auch nach Ablauf der fünf Jahre (hier bis zur Neuwahl am 20. April 2031) im Amt.
    Für den 1. Jänner 1962 ist das Ende `none`, wenn die Neuwahl nach dem 31. Dezember 2026 liegt, sonst die Neuwahl. -/
theorem amtsende_beispiel :
    amtsende ⟨1962, 6, 1⟩ ⟨2031, 4, 20⟩ = some ⟨2027, 12, 31⟩ ∧ amtsende ⟨1980, 6, 1⟩ ⟨2031, 4, 20⟩ = some ⟨2031, 4, 20⟩ ∧
    amtsende ⟨1962, 1, 1⟩ ⟨2031, 4, 20⟩ = none ∧ amtsende ⟨1962, 1, 1⟩ ⟨2026, 4, 20⟩ = some ⟨2026, 4, 20⟩ ∧
    amtsende ⟨1980, 6, 1⟩ ⟨2022, 8, 19⟩ = none := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- § 4 Abs 8: Ist die Neuwahl nach vorzeitigem Ausscheiden (anderer Grund als Abs 6) am `tag` rechtzeitig („innerhalb von drei Monaten“)? Ob ein Ende an einem freien Tag rückt, ist offen. -/
def neuwahlRechtzeitig (ausscheiden tag : Datum) : Wertung :=
  if Datum.lt ausscheiden giltAb then .offen else
  Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate ausscheiden 3) tag

/-- § 4 Abs 6 Satz 4: Ist die Einberufung der Hauptversammlung am `tag` rechtzeitig („binnen vier Wochen“ nach Rechtskraft des Enthebungsbescheides)? Verschiebung offen wie oben. -/
def einberufungRechtzeitig (rechtskraft tag : Datum) : Wertung :=
  if Datum.lt rechtskraft giltAb then .offen else
  Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage rechtskraft 28) tag

/-- Beispiel (beide Seiten, mit Fristende am Wochenende): Scheidet der Kommandant am 30. November 2026 aus, ist die Neuwahl rechnerisch bis 28. Februar 2027 (Sonntag) durchzuführen: am 1. März 2027 `offen`, am 2. März verspätet. Bei Rechtskraft am 2. Februar 2026 ist die
    Einberufung am 2. März noch, am 3. März nicht mehr rechtzeitig. -/
theorem neuwahl_beispiele :
    neuwahlRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = .ja ∧ neuwahlRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = .offen ∧ neuwahlRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 2⟩ = .nein ∧
    einberufungRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ = .ja ∧ einberufungRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 3, 3⟩ = .nein := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- Am 20. August 2022 selbst rechnet das Modell schon, am Tag davor nicht. -/
theorem tirol_mitglieder_geltungsbeginn :
    imAktivdienst ⟨1980, 6, 1⟩ ⟨2022, 8, 20⟩ = .ja ∧
    kassierAlterErfuellt ⟨1990, 6, 15⟩ ⟨2022, 8, 20⟩ = .ja ∧
    amtsende ⟨1980, 6, 1⟩ ⟨2022, 8, 20⟩ = some ⟨2022, 8, 20⟩ ∧
    neuwahlRechtzeitig ⟨2022, 8, 19⟩ ⟨2022, 8, 20⟩ = .offen ∧
    neuwahlRechtzeitig ⟨2022, 8, 20⟩ ⟨2022, 8, 22⟩ = .ja ∧
    einberufungRechtzeitig ⟨2022, 8, 19⟩ ⟨2022, 8, 22⟩ = .offen ∧
    einberufungRechtzeitig ⟨2022, 8, 20⟩ ⟨2022, 8, 22⟩ = .ja := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.TirLFG.Mitglieder
