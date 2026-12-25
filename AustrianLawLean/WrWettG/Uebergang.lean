import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Wettengesetz: Übergang von den alten Berechtigungen (§§ 27 und 30)

Fassung: RIS, Wiener Landesrecht, geltende Fassung am 25. Dezember 2026 (Gesetzesnummer 20000511): § 27 (`LWI40012684`), § 30
(`LWI40013323`). § 27 Abs 1 bis 4 gelten im selben Wortlaut seit dem 14. Mai 2016 (`LWI40011152`, `LWI40011328`); Abs 6 steht erst
seit dem 7. Juli 2018 im Gesetz.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 27 Abs 1:** „Aufgrund von Berechtigungen, die vor dem Zeitpunkt des Inkrafttretens dieses Gesetzes gemäß den Bestimmungen des
  Gesetzes betreffend Gebühren von Totalisateur- und Buchmacherwetten sowie Maßnahmen zur Unterdrückung des Winkelwettwesens, StGBl.
  Nr. 388/1919, […] erteilt wurden, darf die Tätigkeit als Wettunternehmerin oder Wettunternehmer längstens bis zum Ablauf des 31.
  Dezember 2020 ausgeübt werden (Übergangszeit).“ und „Allfällige kürzere Befristungen bleiben erhalten.“
* **§ 27 Abs 3:** „Das Wettreglement und der im § 12 geforderte Bonitätsnachweis sind der Behörde spätestens nach Ablauf von sechs
  Monaten nach Inkrafttreten dieses Gesetzes zur Kenntnis zu bringen bzw. vorzulegen, widrigenfalls die Berechtigung im Sinne des
  Abs. 1 erlischt.“
* **§ 27 Abs 4:** „so sind das Verbot von Livewetten (§ 25 Abs. 1 Z 5) sowie die Identifikations- und Registrierungsverpflichtungen
  gemäß der §§ 16, 19 und 21 spätestens innerhalb von einem Jahr nach Inkrafttreten dieses Gesetzes einzuhalten.“
* **§ 27 Abs 6:** „Aufgrund von Bewilligungen, die vor dem Zeitpunkt des Inkraftretens dieses Gesetzes gemäß den Bestimmungen des
  Gesetzes über den Abschluss und die Vermittlung von Wetten (Wiener Wettengesetz), LGBl. Nr. 26/2016, in der Fassung LGBl. Nr. 26/2016
  oder LGBl. Nr. 48/2016, erteilt wurden, darf die Tätigkeit als Wettunternehmerin oder Wettunternehmer längstens bis zum Ende der
  Befristung der jeweiligen Bewilligung ausgeübt werden.“
* **§ 30 Abs 1:** „Dieses Landesgesetz tritt mit dem Ablauf des Tages seiner Kundmachung im Landesgesetzblatt in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit dem 14. Mai 2016 (RIS; Kundmachung also am 13. Mai 2016). § 27 Abs 1 bis 4 regelt alte Berechtigungen nach dem
Gesetz von 1919, Abs 6 die Bewilligungen nach der Fassung von 2016. Vor dem 14. Mai 2016 geben die Funktionen `none`,
`bewilligung2016Nach27` (Abs 6) vor dem 7. Juli 2018. VwGH 16. 3. 2018,
Ro 2018/02/0001 (ECLI:AT:VWGH:2018:RO2018020001.J02) nennt als Tag des Inkrafttretens den 13. Mai 2016 (den Kundmachungstag, mit
dessen Ablauf das Gesetz nach § 30 Abs 1 in Kraft tritt).

## Rechtsprechung

* **VwGH 16. 11. 2018, Ra 2018/02/0304** (ECLI:AT:VWGH:2018:RA2018020304.L02): »Der klare Wortlaut des § 27 Abs. 3 Wr WettenG 2016
  stellt auf die Vorlage des Wettreglements an die Behörde ab, sodass es auf das bloße Vorhandensein derartiger Bestimmungen beim
  Wettunternehmer nicht ankommt.«
* **VwGH 15. 4. 2019, Ra 2018/02/0087** (ECLI:AT:VWGH:2019:RA2018020087.L02): Die Frist des § 27 Abs 3 ist eine materiellrechtliche
  Frist und nicht restituierbar.
* **VwGH 6. 5. 2020, Ra 2019/02/0131** (ECLI:AT:VWGH:2020:RA2019020131.L05): Die übrigen Anordnungen des Gesetzes gelten in der
  Übergangszeit auch für Inhaber alter Berechtigungen; nur die in den Abs 2 bis 4 genannten haben Fristen (dort: die Hinweispflicht
  nach § 19 war nicht befreit).
* **VwGH 22. 7. 2020, Ra 2020/02/0085** (ECLI:AT:VWGH:2020:RA2020020085.L02): Die Bestellung eines verantwortlichen Beauftragten
  nach § 9 Abs 2 VStG bleibt mit der weitergeltenden Berechtigung wirksam (siehe `WrWettG.Betrieb.beauftragteAbs5`).

Abgefragt: `ris.py judikatur "WettenG Wr §27" --gericht Vwgh` (6 Treffer, alle gesehen).

## Befunde

* **Heute gibt es keine Tätigkeit mehr auf Grund einer Berechtigung von 1919 (`alt_seit_2021_aus`):** Spätestens mit Ende 2020 ist die
  Übergangszeit vorbei, gleich welche Befristung die alte Berechtigung hatte.
* **Wer das Wettreglement nie vorlegte, dessen Berechtigung ist früher erloschen (`ohne_vorlage_erloschen`).** Der letzte Tag der Frist (13. oder 14. November
  2016) ist wegen des Sonntags `offen` (Lesart: materielle Frist, ob § 903 Satz 3 ABGB sinngemäß gilt, ist nicht entschieden).

## Nicht modelliert

* § 27 Abs 2 (Anpassung des Wettreglements an § 15 Abs 2 lit c und d): keine eigene Funktion; die Frist ist die des Abs 3.
* § 27 Abs 5 (anhängige Verfahren führt der Magistrat weiter) und die Zuständigkeitswechsel.
* Welche Berechtigung welcher Fassung angehört: **Annahme.** § 27 Abs 1 nennt bestimmte Fassungen des Gesetzes von 1919
  (im Zitat mit […] gekürzt); `Altberechtigung` setzt voraus, dass die Berechtigung nach einer davon erteilt wurde.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 30 Wiener Wettengesetz, VwGH Ra 2018/02/0304, Ra 2018/02/0087, Ra 2019/02/0131 | `alt_seit_2021_aus`, `ohne_vorlage_erloschen`, `pflicht_vor_frist_nicht`

namespace AustrianLawLean.WrWettG.Uebergang

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

def inKraft : Datum := ⟨2016, 5, 14⟩
def uebergangsende : Datum := ⟨2020, 12, 31⟩

/-- § 27 Abs 3: Ist eine Vorlage an die Behörde an diesem Tag rechtzeitig? `ja` bis 13. November 2016 (Sonntag), `offen` am 14.,
    `nein` danach. -/
def vorlageRechtzeitig (tag : Datum) : Wertung :=
  if Datum.le tag ⟨2016, 11, 13⟩ then .ja
  else if Datum.le tag ⟨2016, 11, 14⟩ then .offen
  else .nein

/-- Die Unterlagen einer alten Berechtigung nach dem Gesetz von 1919. -/
structure Altberechtigung where
  /-- Kürzere Befristung nach § 27 Abs 1 letzter Satz; `none`: keine. -/
  befristetBis : Option Datum
  /-- Tag, an dem das Wettreglement der Behörde zur Kenntnis gebracht wurde. -/
  reglementVorgelegt : Option Datum
  /-- Tag, an dem der Bonitätsnachweis nach § 12 vorgelegt wurde. -/
  bonitaetVorgelegt : Option Datum

/-- Ende der Ausübung nach Abs 1: die kürzere Befristung oder der 31. Dezember 2020. -/
def ausuebungEnde (a : Altberechtigung) : Datum :=
  match a.befristetBis with
  | none => uebergangsende
  | some b => if Datum.le b uebergangsende then b else uebergangsende

/-- Ob eine Vorlage als fristgerecht zählt (`none`: nie vorgelegt). -/
private def vorlage (v : Option Datum) : Wertung := v.elim .nein vorlageRechtzeitig

/-- § 27 Abs 1 und 3: Steht § 27 der Ausübung auf Grund der alten Berechtigung am Tag `tag` nicht entgegen? `ja` heißt nur das:
    „längstens“ ist eine Obergrenze, ein Erlöschen oder eine Entziehung aus anderem Grund prüft die Funktion nicht. Bis zum
    13. November 2016 läuft die Frist des Abs 3 noch; am 14. kann noch vorgelegt werden (`offen`). Vor dem Inkrafttreten `none`. -/
def altNach27 (a : Altberechtigung) (tag : Datum) : Option Wertung :=
  if Datum.lt tag inKraft then none
  else if Datum.lt (ausuebungEnde a) tag then some .nein
  else if Datum.le tag ⟨2016, 11, 13⟩ then some .ja
  else if Datum.le tag ⟨2016, 11, 14⟩ then
    some (Wertung.und (a.reglementVorgelegt.elim .offen vorlageRechtzeitig) (a.bonitaetVorgelegt.elim .offen vorlageRechtzeitig))
  else some (Wertung.und (vorlage a.reglementVorgelegt) (vorlage a.bonitaetVorgelegt))

/-- § 27 Abs 6: Bewilligung nach der Fassung von 2016: § 27 steht bis zum Ende ihrer Befristung nicht entgegen (Obergrenze; § 8 prüft
    die Funktion nicht). `none` vor dem 7. Juli 2018, weil es Abs 6 davor nicht gab. -/
def bewilligung2016Nach27 (befristetBis tag : Datum) : Option Bool :=
  if Datum.lt tag ⟨2018, 7, 7⟩ then none else some (Datum.le tag befristetBis)

/-- § 27 Abs 4: Ab wann binden Livewetten-Verbot und Identifizierung die Inhaber alter Berechtigungen? `nein` (noch nicht) bis
    12. Mai 2017, `offen` an den Tagen, an denen der Jahrestag auf das Wochenende fällt (13. bis 15. Mai 2017, Lesart), danach `ja`. -/
def altPflichtAbs4Gilt (tag : Datum) : Option Wertung :=
  if Datum.lt tag inKraft then none
  else if Datum.lt tag ⟨2017, 5, 13⟩ then some .nein
  else if Datum.le tag ⟨2017, 5, 15⟩ then some .offen
  else some .ja

/-! ## Sätze -/

/-- Seit dem 1. Jänner 2021 darf niemand mehr auf Grund einer Berechtigung von 1919 ausüben, gleich wie sie befristet war. -/
theorem alt_seit_2021_aus (a : Altberechtigung) (t : Datum) (hk : Datum.lt t inKraft = false)
    (h : Datum.lt uebergangsende t = true) : altNach27 a t = some .nein := by
  have he : Datum.lt (ausuebungEnde a) t = true := by
    unfold ausuebungEnde
    split
    · exact h
    · split
      · rename_i hle
        simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
        omega
      · exact h
  unfold altNach27
  simp [hk, he]

/-- Wer das Wettreglement nie vorgelegt hat, darf nach dem 14. November 2016 nicht mehr ausüben. -/
theorem ohne_vorlage_erloschen (a : Altberechtigung) (t : Datum) (hk : Datum.lt t inKraft = false)
    (h : a.reglementVorgelegt = none) (ht : Datum.le t ⟨2016, 11, 13⟩ = false) (ht' : Datum.le t ⟨2016, 11, 14⟩ = false) :
    altNach27 a t = some .nein := by
  unfold altNach27 vorlage
  rw [h]
  simp only [hk, ht, ht', Bool.false_eq_true, ite_false, Option.elim_none]
  split
  · rfl
  · cases a.bonitaetVorgelegt <;> simp [Wertung.und] <;> cases vorlageRechtzeitig _ <;> rfl

/-- Vor dem 13. Mai 2017 bindet das Livewetten-Verbot die alten Berechtigungen noch nicht. -/
theorem pflicht_vor_frist_nicht (t : Datum) (hk : Datum.lt t inKraft = false) (h : Datum.lt t ⟨2017, 5, 13⟩ = true) :
    altPflichtAbs4Gilt t = some .nein := by
  unfold altPflichtAbs4Gilt
  simp [hk, h]

/-! ## Beispiele -/

def musterAlt : Altberechtigung := ⟨none, some ⟨2016, 10, 1⟩, some ⟨2016, 10, 1⟩⟩

example : altNach27 musterAlt ⟨2020, 12, 31⟩ = some .ja ∧ altNach27 musterAlt ⟨2021, 1, 1⟩ = some .nein ∧
    altNach27 musterAlt ⟨2026, 12, 25⟩ = some .nein ∧ altNach27 musterAlt ⟨2016, 5, 13⟩ = none := by decide

/-- Kürzere Befristung bis 30. Juni 2018 bleibt; eine längere (2025) wird auf 2020 gekürzt. -/
example : altNach27 { musterAlt with befristetBis := some ⟨2018, 6, 30⟩ } ⟨2018, 6, 30⟩ = some .ja ∧
    altNach27 { musterAlt with befristetBis := some ⟨2018, 6, 30⟩ } ⟨2018, 7, 1⟩ = some .nein ∧
    altNach27 { musterAlt with befristetBis := some ⟨2025, 1, 1⟩ } ⟨2021, 1, 1⟩ = some .nein := by decide

/-- Vorlage am 13., 14. und 15. November 2016. -/
example : altNach27 { musterAlt with bonitaetVorgelegt := some ⟨2016, 11, 13⟩ } ⟨2017, 1, 1⟩ = some .ja ∧
    altNach27 { musterAlt with bonitaetVorgelegt := some ⟨2016, 11, 14⟩ } ⟨2017, 1, 1⟩ = some .offen ∧
    altNach27 { musterAlt with bonitaetVorgelegt := some ⟨2016, 11, 15⟩ } ⟨2017, 1, 1⟩ = some .nein ∧
    altNach27 { musterAlt with reglementVorgelegt := none } ⟨2016, 11, 13⟩ = some .ja ∧
    altNach27 { musterAlt with reglementVorgelegt := none } ⟨2016, 11, 14⟩ = some .offen ∧
    altNach27 { musterAlt with reglementVorgelegt := none } ⟨2016, 11, 15⟩ = some .nein := by decide

example : bewilligung2016Nach27 ⟨2019, 3, 31⟩ ⟨2019, 3, 31⟩ = some true ∧
    bewilligung2016Nach27 ⟨2019, 3, 31⟩ ⟨2019, 4, 1⟩ = some false ∧
    bewilligung2016Nach27 ⟨2019, 3, 31⟩ ⟨2018, 7, 6⟩ = none ∧
    bewilligung2016Nach27 ⟨2019, 3, 31⟩ ⟨2018, 7, 7⟩ = some true := by decide

example : altPflichtAbs4Gilt ⟨2017, 5, 12⟩ = some .nein ∧ altPflichtAbs4Gilt ⟨2017, 5, 13⟩ = some .offen ∧
    altPflichtAbs4Gilt ⟨2017, 5, 15⟩ = some .offen ∧ altPflichtAbs4Gilt ⟨2017, 5, 16⟩ = some .ja := by decide

end AustrianLawLean.WrWettG.Uebergang
