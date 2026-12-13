import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter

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

Abgefragt am 13. Dezember 2026: `ris.py judikatur "LFG 2001 §26" --gericht Vwgh` und `--gericht Justiz` (je 0 Treffer) und `ris.py judikatur --suchworte "Feuerwehrgesetz Aufnahme Mitglied" --gericht Vwgh` (0 Treffer). Ein Rechtssatz zu §§ 2, 4, 5, 6 oder 17 LFG 2001 wurde nicht gefunden. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Der aktive Dienst endet immer am 31. Dezember (`aktivdienst_jahresende`):** Wer das 65. Lebensjahr in einem Jahr vollendet, bleibt bis zum Ablauf dieses
  Jahres im aktiven Dienst, gleich an welchem Tag im Jahr sie oder er Geburtstag hat; alle in einem Jahr Geborenen scheiden am selben Tag aus.
* **Das Amt endet mit dem früheren der beiden Enden (`amtsende_frueher`, `amtsende_beispiel`):** Ein Kommandant, der kurz vor der Altersgrenze gewählt wird, hat nicht die vollen
  fünf Jahre, sondern endet mit dem Jahr des 65. Lebensjahres (§ 17 Abs 2 vor § 4 Abs 1). Die Dauer der Funktionsperiode ist dabei als Vortag des fünften Jahrestags gelesen
  (**Lesart**).
* **Mindeststärke (`mindeststaerke_monoton`):** Zwanzig Mitglieder genügen immer, zehn bis neunzehn nur bei entsprechender Ausrüstung (Wertung); weniger als zehn nie. „Mit doppelter
  Besetzung“ ist als Verdoppelung der Löschgruppe von zehn auf zwanzig Mitglieder gelesen (**Lesart**).
* **Pflichtfeuerwehr (`pflichtalter_grenzen`):** Das 60. Lebensjahr „überschritten“ hat nach der hier gewählten **Lesart**, wer den 60. Geburtstag hinter sich hat (ab dem Tag nach dem 60. Geburtstag);
  der Wortlaut nennt den Tag nicht, und für das Wort „überschritten“ fand sich keine Rechtsprechung.

**Annahmen:** Das Alter wird nach § 903 Satz 1 ABGB mit dem Beginn des Geburtstags vollendet; Tatsachen (Ausbildung, Wählbarkeit) sind Eingaben.

## Nicht modelliert

* § 1 (Aufgaben), § 2 Abs 1, 3 bis 5, § 3 (Leitung), § 4 Abs 4 (Wahlvorschläge, Stichwahl), Abs 5 bis 7 (Bestätigung, Enthebung, Dienststellungen), § 4a (Feuerwehrausschuss),
  § 5 Abs 1, 2, 3 lit b bis e und 4, §§ 7 bis 16, 18 bis 22, § 24a, §§ 25, 27, 29 bis 31.
* Die Wählbarkeit zum Gemeinderat (Tiroler Gemeindewahlordnung 1994); was „hinlänglich vertraut“ heißt (hier Parameter).
* Der Wortlaut der Reserve nach „Nähere Bestimmungen […] in der Satzung“ (§ 17 Abs 1 Satz 4).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TirLFG.Mitglieder

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## § 2 Abs 2: Mindeststärke -/

/-- § 2 Abs 2: Kann eine Freiwillige Feuerwehr mit `mitglieder` Mitgliedern gebildet werden? **Lesart:** „Mindeststärke von einer Löschgruppe (zehn
    Mitglieder) mit doppelter Besetzung“ sind zwanzig Mitglieder; mit nur einer Löschgruppe (zehn bis neunzehn Mitglieder) geht es, „wenn durch entsprechende
    Ausrüstung […] die Erfüllung der Aufgaben nach § 1 Abs. 1 sichergestellt ist“ (Wertung `ausruestungSichert`). -/
def bildungMoeglich (mitglieder : Nat) (ausruestungSichert : Wertung) : Wertung :=
  if 20 ≤ mitglieder then .ja else if 10 ≤ mitglieder then ausruestungSichert else .nein

/-- Befund: Mehr Mitglieder machen die Bildung nie weniger möglich, und die Ausrüstungswertung wirkt monoton. -/
theorem mindeststaerke_monoton (m n : Nat) (w w' : Wertung) (hmn : m ≤ n) (hw : Wertung.Verfeinert w w') :
    bildungMoeglich m w = .ja → bildungMoeglich n w' = .ja := by
  unfold bildungMoeglich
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

/-- Beispiel (beide Seiten beider Grenzen): neunzehn Mitglieder mit gesicherter Ausrüstung genügen (`ja`), zwanzig immer; neun nie; zehn mit offener Ausrüstungswertung `offen`. -/
theorem bildung_beispiele :
    bildungMoeglich 19 .ja = .ja ∧ bildungMoeglich 19 .nein = .nein ∧ bildungMoeglich 20 .nein = .ja ∧
    bildungMoeglich 9 .ja = .nein ∧ bildungMoeglich 10 .offen = .offen := by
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
def pflichtalterErfuellt (geburt stichtag : Datum) : Bool :=
  Datum.vollendetAmAnfang geburt stichtag 18 && !Datum.vollendetNachAblauf geburt stichtag 60

/-- Beispiel (beide Seiten beider Grenzen): Geboren am 10. März 1966 ist man am 10. März 2026 (60. Geburtstag) noch bestellbar, am 11. März 2026 nicht mehr;
    geboren am 15. Juni 2008 ist man am 14. Juni 2026 noch zu jung und am 15. Juni 2026 (18. Geburtstag) bestellbar. -/
theorem pflichtalter_grenzen :
    pflichtalterErfuellt ⟨1966, 3, 10⟩ ⟨2026, 3, 10⟩ = true ∧ pflichtalterErfuellt ⟨1966, 3, 10⟩ ⟨2026, 3, 11⟩ = false ∧
    pflichtalterErfuellt ⟨2008, 6, 15⟩ ⟨2026, 6, 14⟩ = false ∧ pflichtalterErfuellt ⟨2008, 6, 15⟩ ⟨2026, 6, 15⟩ = true := by
  decide

/-! ## § 17: Altersgrenze -/

/-- § 17 Abs 1 Satz 1 und Abs 2: letzter Tag des aktiven Dienstes und des Amtes: der 31. Dezember des Jahres, in dem das 65. Lebensjahr vollendet wird
    (Geburtsjahr plus 65). -/
def aktivdienstLetzterTag (geburt : Datum) : Datum := ⟨geburt.jahr + 65, 12, 31⟩

/-- Ist das Mitglied am `stichtag` noch im aktiven Dienst (Altersgrenze)? -/
def imAktivdienst (geburt stichtag : Datum) : Bool := Datum.le stichtag (aktivdienstLetzterTag geburt)

/-- Befund: Der aktive Dienst dauert bis zum Ende des Jahres der Vollendung des 65. Lebensjahres: für jeden gültigen Stichtag genau dann, wenn dessen Jahr
    höchstens Geburtsjahr plus 65 ist. -/
theorem aktivdienst_jahresende (geburt stichtag : Datum) (h : stichtag.gueltig = true) :
    imAktivdienst geburt stichtag = true ↔ stichtag.jahr ≤ geburt.jahr + 65 := by
  have h31 := Datum.tag_le_31 stichtag h
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  unfold imAktivdienst aktivdienstLetzterTag Datum.le
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

/-- Beispiel (beide Seiten): Wer 1962 geboren ist, ist am 31. Dezember 2027 noch im aktiven Dienst, am 1. Jänner 2028 nicht mehr. -/
theorem aktivdienst_grenze :
    imAktivdienst ⟨1962, 6, 1⟩ ⟨2027, 12, 31⟩ = true ∧ imAktivdienst ⟨1962, 6, 1⟩ ⟨2028, 1, 1⟩ = false := by
  decide

/-- § 17 Abs 1 Satz 3: Letzter Tag der Reserve: Die Zugehörigkeit endet „mit Ablauf von fünf Jahren ab Eintritt in die Reserve“. **Lesart:** Eintritt am 1. Jänner nach dem
    Ende des aktiven Dienstes, Ende am 31. Dezember fünf Jahre später (Geburtsjahr plus 70). -/
def reserveLetzterTag (geburt : Datum) : Datum := ⟨geburt.jahr + 70, 12, 31⟩

/-- Beispiel: Wer 1962 geboren ist, gehört bis zum 31. Dezember 2032 der Reserve an. -/
theorem reserve_beispiel : reserveLetzterTag ⟨1962, 6, 1⟩ = ⟨2032, 12, 31⟩ := by decide

/-! ## § 4: Wahl und Amtsdauer -/

/-- § 4 Abs 3 Satz 1: Kassier und Schriftführer müssen „spätestens am Tag der Wahl das 18. Lebensjahr vollendet“ haben. -/
def kassierAlterErfuellt (geburt wahltag : Datum) : Bool := Datum.vollendetAmAnfang geburt wahltag 18

/-- Beispiel (beide Seiten): Wer am 15. Juni 2008 geboren ist, ist am 14. Juni 2026 noch nicht, am 15. Juni 2026 (18. Geburtstag) als Kassier oder Schriftführer wählbar. -/
theorem kassier_alter_grenze :
    kassierAlterErfuellt ⟨2008, 6, 15⟩ ⟨2026, 6, 14⟩ = false ∧ kassierAlterErfuellt ⟨2008, 6, 15⟩ ⟨2026, 6, 15⟩ = true := by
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

/-- § 4 Abs 1 Satz 1 und § 17 Abs 2: Letzter Tag des Amtes einer oder eines am `wahltag` Gewählten: das frühere von „fünf Jahren“ und Ende des Jahres des 65. Lebensjahres.
    **Lesart:** Die fünf Jahre enden am Vortag des fünften Jahrestags der Wahl; „sie bleiben bis zur Neuwahl im Amt“ (Satz 2) bleibt unberücksichtigt, weil die Altersgrenze „jedenfalls“ gilt. -/
def amtsende (geburt wahltag : Datum) : Datum :=
  let periode := Datum.vortag (Datum.plusJahre wahltag 5)
  if Datum.le periode (aktivdienstLetzterTag geburt) then periode else aktivdienstLetzterTag geburt

/-- Hilfssatz: Ist `a` nicht vor oder gleich `b`, dann ist `b` vor oder gleich `a` (Totalität der kalendarischen Ordnung). -/
theorem le_total_datum (a b : Datum) (h : Datum.le a b = false) : Datum.le b a = true := by
  unfold Datum.le at h ⊢
  simp only [Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_iff_eq, Bool.or_eq_true, Bool.and_eq_true,
    decide_eq_true_eq, beq_eq_false_iff_ne, ne_eq] at h ⊢
  omega

/-- Befund: Das Amt endet nie nach der Altersgrenze und nie nach der Funktionsperiode (beides ist bewiesen), und es endet genau mit dem früheren der beiden Tage. -/
theorem amtsende_frueher (geburt wahltag : Datum) :
    Datum.le (amtsende geburt wahltag) (aktivdienstLetzterTag geburt) = true ∧
    Datum.le (amtsende geburt wahltag) (Datum.vortag (Datum.plusJahre wahltag 5)) = true ∧
    (amtsende geburt wahltag = Datum.vortag (Datum.plusJahre wahltag 5) ∨ amtsende geburt wahltag = aktivdienstLetzterTag geburt) := by
  unfold amtsende
  dsimp only
  split
  · rename_i h
    refine ⟨h, ?_, Or.inl rfl⟩
    unfold Datum.le
    simp
  · rename_i h
    have hf : Datum.le (Datum.vortag (Datum.plusJahre wahltag 5)) (aktivdienstLetzterTag geburt) = false := by
      revert h; cases Datum.le (Datum.vortag (Datum.plusJahre wahltag 5)) (aktivdienstLetzterTag geburt) <;> simp
    refine ⟨?_, le_total_datum _ _ hf, Or.inr rfl⟩
    unfold Datum.le
    simp

/-- Beispiel: Wer 1962 geboren ist und am 1. März 2026 gewählt wird, scheidet nach dem Altersgrenze-Ende am 31. Dezember 2027 aus dem Amt (und nicht erst am
    28. Februar 2031); wer 1980 geboren ist, am 28. Februar 2031. -/
theorem amtsende_beispiel :
    amtsende ⟨1962, 6, 1⟩ ⟨2026, 3, 1⟩ = ⟨2027, 12, 31⟩ ∧ amtsende ⟨1980, 6, 1⟩ ⟨2026, 3, 1⟩ = ⟨2031, 2, 28⟩ := by
  unfold amtsende
  constructor <;> decide +kernel

/-- § 4 Abs 8: Spätester Tag der Neuwahl nach vorzeitigem Ausscheiden aus einem anderen als dem in Abs 6 genannten Grund: drei Monate. -/
def neuwahlSpaetestens (ausscheiden : Datum) : Datum := Datum.plusMonate ausscheiden 3

/-- § 4 Abs 6 Satz 4: Spätester Tag der Einberufung der Hauptversammlung nach Rechtskraft des Enthebungsbescheides: vier Wochen (28 Tage). -/
def einberufungSpaetestens (rechtskraft : Datum) : Datum := Datum.plusTage rechtskraft 28

/-- Beispiel: Scheidet der Kommandant am 30. November 2026 aus, ist die Neuwahl spätestens am 28. Februar 2027 durchzuführen (Klemmregel); bei Rechtskraft der Enthebung am
    1. Februar 2026 ist die Hauptversammlung spätestens am 1. März 2026 einzuberufen. -/
theorem neuwahl_beispiele :
    neuwahlSpaetestens ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ ∧ einberufungSpaetestens ⟨2026, 2, 1⟩ = ⟨2026, 3, 1⟩ := by
  unfold neuwahlSpaetestens einberufungSpaetestens
  constructor <;> decide +kernel

end AustrianLawLean.TirLFG.Mitglieder
