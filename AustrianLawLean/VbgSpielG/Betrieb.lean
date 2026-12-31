import AustrianLawLean.VbgSpielG.Bewilligung
import AustrianLawLean.VbgSpielG.Strafen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberg: Pflichten des Inhabers, Entfernung und Eigentumsverlust (§§ 5 bis 8 und 10 Spielapparategesetz)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer 20000256 (Spielapparategesetz), Fassung in Kraft am 31. Dezember 2026.
Dokumentnummern: § 5 `LVB40042242`, § 6 `LVB40003521`, § 7 `LVB40042243` (seit 1. Juli 2022), § 8 `LVB40003523`, § 10
`LVB40042244`.

Zitate (wörtlich, gekürzt mit …):
* **§ 5 Abs 1** (LVB40042242): „Der Bewilligungsinhaber hat den Spielbetrieb ständig zu überwachen. Er kann damit auch einen Stellvertreter betrauen. Der Stellvertreter ist der Bezirkshauptmannschaft namhaft zu machen. Der Stellvertreter muss die Voraussetzungen des § 2 Abs. 2 erfüllen.“
* **§ 5 Abs 2** (LVB40042242): „Der Bewilligungsinhaber hat dafür zu sorgen, dass beim Spielbetrieb die gesetzlichen Bestimmungen und die aufgrund des Gesetzes erlassenen Anordnungen eingehalten werden. Hiezu hat der Bewilligungsinhaber festzustellen, ob die Besucher das allenfalls notwendige Mindestalter erreicht haben.“
* **§ 5 Abs 3** (LVB40042242): „Falls gemäß Abs. 1 ein Stellvertreter betraut ist, treffen diesen die Verpflichtungen nach Abs. 2.“
* **§ 6 Abs 1** (LVB40003521): „Den Organen … ist jederzeit Zutritt zu allen Räumen, in denen Spielapparate aufgestellt sind, zu gewähren und sind die erforderlichen Auskünfte zu erteilen.“
* **§ 7 Abs 2** (LVB40042243): „Die Bezirkshauptmannschaft hat die Entfernung eines Spielapparates mindestens einen Monat auf dem Veröffentlichungsportal im Internet zu veröffentlichen … Die Veröffentlichung hat die Aufforderung an den Eigentümer des Spielapparates zu enthalten, sich binnen der Veröffentlichungsfrist bei der Bezirkshauptmannschaft zu melden und sein Eigentum nachzuweisen. Meldet sich der Eigentümer innerhalb dieser Frist nicht, so geht das Eigentum am Spielapparat einschließlich des darin enthaltenen Geldes auf das Land über.“
* **§ 10 Abs 2** (LVB40042244): „Kundmachungen nach § 7 Abs. 2 in der Fassung vor LGBl.Nr. 4/2022, die vor dem 1. Juli 2022 begonnen wurden, sind nach den Bestimmungen in der Fassung vor LGBl.Nr. 4/2022 zu beenden.“

## Lesarten

* **Ein Monat** (§ 7 Abs 2 Satz 1): Ein Ende am Tag, der dem Beginn in der Zahl entspricht, oder später genügt; ein Ende am Tag davor
  ist wegen der Zählung des ersten Tages `offen`; früher ist die Veröffentlichung zu kurz. Was eine zu kurze Veröffentlichung für das
  Eigentum bedeutet, sagt der Text nicht: `offen`.
* **Fristende an einem freien Tag**: Ob das Ende nach § 33 Abs 2 AVG auf den nächsten Werktag rückt, sagt der Text nicht; die Tage
  dazwischen sind `offen`.
* **Meldung und Nachweis**: Den Eigentumsübergang knüpft Satz 3 nur an die fehlende Meldung. Wer sich rechtzeitig meldet, aber das
  Eigentum nicht nachweist, ist `offen`.
* **Kundmachungen vor dem 1. Juli 2022** laufen nach der Vorfassung weiter (§ 10 Abs 2): `offen`, die Vorfassung ist nicht gelesen.

## Befunde

* Meldet sich der Eigentümer eines entfernten Apparates nicht in der veröffentlichten Frist von mindestens einem Monat, gehen Apparat
  und enthaltenes Geld auf das Land über (`eigentum_ans_land_ohne_meldung`).
* Die Pflichten nach §§ 5 und 6 sind nach § 9 Abs 1 lit b strafbar (`pflichtverletzung_uebertretung`).

## Nicht modelliert

* Die Entfernung nach § 7 Abs 1 steht im Ermessen („kann“).
* Kosten und Gefahr der Entfernung, die unmittelbare Befehls- und Zwangsgewalt und die Mitwirkung der Bundespolizei (§ 8).

## Stellen ohne eigene Rechnung

@nicht-modelliert 20000256/p5@LVB40042242/abs1/satz2: Erlaubnis, einen Stellvertreter zu betrauen
@nicht-modelliert 20000256/p5@LVB40042242/abs1/satz5: Nachweisform, § 2 Abs 6a gilt sinngemäß
@nicht-modelliert 20000256/p6@LVB40003521/abs2/satz2: Umfang des Überprüfungsrechts, auch außerhalb der Betriebsstätte
@nicht-modelliert 20000256/p6@LVB40003521/abs3: unmittelbare Befehls- und Zwangsgewalt
@nicht-modelliert 20000256/p7@LVB40042243/abs1: Entfernung im Ermessen der Behörde
@nicht-modelliert 20000256/p7@LVB40042243/abs2/satz4: Verständigung des bekannten Eigentümers, keine Folge am Eigentum geregelt
@nicht-modelliert 20000256/p8@LVB40003523/t1/satz1-2: Mitwirkung der Bundespolizei
@nicht-modelliert 20000256/p5@LVB40042242/abs3/satz2: Änderungsvermerk
@nicht-modelliert 20000256/p7@LVB40042243/abs2/satz5: Änderungsvermerk
@nicht-modelliert 20000256/p10@LVB40042244/abs1/satz1-2: Inkrafttreten der Novelle LGBl. Nr. 4/2022
-/
-- Modultabelle: §§ 5 bis 8, 10 Vlbg SpielapparateG | `eigentum_ans_land_ohne_meldung`, `pflichtverletzung_uebertretung`

namespace AustrianLawLean.VbgSpielG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.VbgSpielG.Bewilligung (Antrag persoenlich beispielAntrag beispielPerson)
open AustrianLawLean.VbgSpielG.Strafen (uebertretung beispielTat)

/-! ## Pflichten (§§ 2 Abs 13, 5 und 6) -/

/-- Wie der Inhaber seine Pflichten erfüllt. Jede Angabe ist eine Wertung (ob sie erfüllt ist, stellt die Behörde fest). -/
structure Pflichten where
  /-- Spielbetrieb ständig überwacht, selbst oder durch den Stellvertreter (§ 5 Abs 1). -/
  ueberwacht : Wertung
  /-- Ein betrauter Stellvertreter ist der Bezirkshauptmannschaft namhaft gemacht (§ 5 Abs 1); ohne Stellvertreter `ja`. -/
  stellvertreterNamhaft : Wertung
  /-- Beim Spielbetrieb werden Gesetz und Anordnungen eingehalten (§ 5 Abs 2 Satz 1; bei Stellvertreter trifft ihn die Pflicht, Abs 3). -/
  eingehalten : Wertung
  /-- Ein notwendiges Mindestalter der Besucher ist festgestellt (§ 5 Abs 2 Satz 2); ohne Altersgrenze `ja`. -/
  alterFestgestellt : Wertung
  /-- Den Organen wurde jederzeit Zutritt gewährt und Auskunft erteilt (§ 6 Abs 1). -/
  zutrittUndAuskunft : Wertung
  /-- Eine Überprüfung wurde nicht behindert; nötige Probespiele wurden unentgeltlich ermöglicht (§ 6 Abs 2). -/
  ueberpruefungErmoeglicht : Wertung
  /-- Der Hauptwohnsitz ist der Behörde bekannt (§ 2 Abs 13). -/
  wohnsitzBekannt : Wertung

/-- Eine Pflicht ist verletzt (§ 9 Abs 1 lit b): sobald eine nicht erfüllt ist. Eine offene Angabe bleibt offen.
    @key 20000256/p5/abs1/satz1
    @key 20000256/p5/abs1/satz3
    @key 20000256/p5/abs2/satz1-2
    @key 20000256/p5/abs3/satz1
    @key 20000256/p6/abs1
    @key 20000256/p6/abs2/satz1
    @key 20000256/p6/abs2/satz3 -/
def pflichtVerletzt (p : Pflichten) : Wertung :=
  nicht (und p.ueberwacht (und p.stellvertreterNamhaft (und p.eingehalten (und p.alterFestgestellt
    (und p.zutrittUndAuskunft (und p.ueberpruefungErmoeglicht p.wohnsitzBekannt))))))

/-- § 5 Abs 1: Ein Stellvertreter muss die persönlichen Voraussetzungen des § 2 Abs 2 erfüllen (die Person des Antrags ist hier der
Stellvertreter).
    @key 20000256/p5/abs1/satz4 -/
def stellvertreterGeeignet (a : Antrag) : Wertung := persoenlich a

/-! ## Veröffentlichung und Eigentumsübergang (§ 7 Abs 2) -/

/-- Die Fassung seit 1. Juli 2022; ältere Kundmachungen laufen nach der Vorfassung weiter (§ 10 Abs 2). -/
def ab2022 : Datum := ⟨2022, 7, 1⟩

/-- Ob eine Veröffentlichung von `beginn` bis `ende` mindestens einen Monat dauert (§ 7 Abs 2 Satz 1). -/
def veroeffentlichungLangGenug (beginn ende : Datum) : Wertung :=
  if Datum.le (Datum.plusMonate beginn 1) ende then ja
  else if decide ((Datum.plusMonate beginn 1).toTag = ende.toTag + 1) then offen else nein

/-- Die Meldung des Eigentümers. -/
inductive Meldung where
  /-- Er hat sich bis heute nicht gemeldet. -/
  | keine
  /-- Er hat sich am Tag `tag` gemeldet; `nachgewiesen`: das Eigentum ist nachgewiesen. -/
  | am (tag : Datum) (nachgewiesen : Bool)

/-- Ist das Eigentum am entfernten Apparat samt Geld am Tag `stichtag` auf das Land übergegangen (§ 7 Abs 2)? `beginn` und `ende` sind
die Veröffentlichung. Vor dem 1. Juli 2022 begonnene Veröffentlichungen und zu kurze Veröffentlichungen: `offen`.
    @key 20000256/p7/abs2/satz1-3
    @key 20000256/p10/abs2 -/
def eigentumAnsLand (beginn ende : Datum) (m : Meldung) (stichtag : Datum) : Wertung :=
  if Datum.lt beginn ab2022 then offen
  else if veroeffentlichungLangGenug beginn ende != ja then offen
  else match m with
    | .keine => nicht (Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung ende stichtag)
    | .am tag nachgewiesen =>
      match Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung ende tag with
      | ja => if nachgewiesen then nein else offen
      | nein => ja
      | offen => offen

/-! ## Beispiel und Sätze -/

/-- Beispiel: alle Pflichten erfüllt. -/
def beispielPflichten : Pflichten := ⟨ja, ja, ja, ja, ja, ja, ja⟩

/-- Sind alle Pflichten erfüllt, liegt keine Verletzung vor; jede einzelne nicht erfüllte Pflicht ist eine Verletzung. -/
theorem jede_pflicht_zaehlt :
    pflichtVerletzt beispielPflichten = nein ∧ pflichtVerletzt { beispielPflichten with ueberwacht := nein } = ja ∧
      pflichtVerletzt { beispielPflichten with stellvertreterNamhaft := nein } = ja ∧
      pflichtVerletzt { beispielPflichten with eingehalten := nein } = ja ∧
      pflichtVerletzt { beispielPflichten with alterFestgestellt := nein } = ja ∧
      pflichtVerletzt { beispielPflichten with zutrittUndAuskunft := nein } = ja ∧
      pflichtVerletzt { beispielPflichten with ueberpruefungErmoeglicht := nein } = ja ∧
      pflichtVerletzt { beispielPflichten with wohnsitzBekannt := nein } = ja ∧
      pflichtVerletzt { beispielPflichten with ueberwacht := offen } = offen := by decide

/-- Eine verletzte Pflicht ist eine Übertretung nach § 9 Abs 1 lit b. -/
theorem pflichtverletzung_uebertretung :
    uebertretung { beispielTat with ueberlassen := false, pflichtVerletzt := pflichtVerletzt { beispielPflichten with ueberwacht := nein } } = ja := by
  decide

/-- Ein Stellvertreter ohne Hauptwohnsitz im Inland ist nicht geeignet. -/
theorem stellvertreter_ohne_wohnsitz :
    stellvertreterGeeignet { beispielAntrag with person := { beispielPerson with hauptwohnsitz := false } } = nein ∧
      stellvertreterGeeignet beispielAntrag = ja := by decide

/-- Veröffentlicht ab Montag, 2. März 2026: ein Monat endet am 2. April; der 1. April ist offen, der 31. März zu kurz. -/
theorem veroeffentlichung_ein_monat :
    veroeffentlichungLangGenug ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = ja ∧ veroeffentlichungLangGenug ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ = offen ∧
      veroeffentlichungLangGenug ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = nein := by decide +kernel

/-- Ohne Meldung: am letzten Tag (Donnerstag, 2. April 2026) noch nicht übergegangen, am Tag nach einem sicheren Ende schon. -/
theorem eigentum_ans_land_ohne_meldung :
    eigentumAnsLand ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ .keine ⟨2026, 4, 2⟩ = nein ∧
      eigentumAnsLand ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ .keine ⟨2026, 4, 3⟩ = ja := by decide +kernel

/-- Fällt das Ende auf einen Samstag (Samstag, 2. Mai 2026), ist der Montag offen: ob die Frist auf den Werktag rückt, sagt der Text nicht. -/
theorem eigentum_ende_am_samstag :
    eigentumAnsLand ⟨2026, 4, 2⟩ ⟨2026, 5, 2⟩ .keine ⟨2026, 5, 4⟩ = offen ∧
      eigentumAnsLand ⟨2026, 4, 2⟩ ⟨2026, 5, 2⟩ .keine ⟨2026, 5, 5⟩ = ja := by decide +kernel

/-- Rechtzeitige Meldung mit Nachweis verhindert den Übergang, ohne Nachweis bleibt es offen, verspätete Meldung hilft nicht. -/
theorem eigentum_mit_meldung :
    eigentumAnsLand ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ (.am ⟨2026, 4, 2⟩ true) ⟨2026, 6, 1⟩ = nein ∧
      eigentumAnsLand ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ (.am ⟨2026, 3, 9⟩ false) ⟨2026, 6, 1⟩ = offen ∧
      eigentumAnsLand ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ (.am ⟨2026, 4, 3⟩ true) ⟨2026, 6, 1⟩ = ja := by decide +kernel

/-- Alte Kundmachungen (vor dem 1. Juli 2022) und zu kurze Veröffentlichungen bleiben offen. -/
theorem eigentum_uebergang_und_kurz :
    eigentumAnsLand ⟨2022, 6, 30⟩ ⟨2022, 8, 2⟩ .keine ⟨2023, 1, 1⟩ = offen ∧
      eigentumAnsLand ⟨2022, 7, 1⟩ ⟨2022, 8, 2⟩ .keine ⟨2023, 1, 1⟩ = ja ∧
      eigentumAnsLand ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ .keine ⟨2026, 6, 1⟩ = offen := by decide +kernel

/-- Ist die Veröffentlichung um einen Tag zu kurz oder zu kurz, gehört dem Land nichts sicher, auch mit Meldung ohne Nachweis; eine Meldung am
Montag nach einem Samstag als Ende bleibt offen. -/
theorem eigentum_kurz_mit_meldung :
    eigentumAnsLand ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ .keine ⟨2026, 6, 1⟩ = offen ∧
      eigentumAnsLand ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ (.am ⟨2026, 3, 9⟩ false) ⟨2026, 6, 1⟩ = offen ∧
      eigentumAnsLand ⟨2026, 4, 2⟩ ⟨2026, 5, 2⟩ (.am ⟨2026, 5, 4⟩ true) ⟨2026, 6, 1⟩ = offen := by
  decide +kernel

end AustrianLawLean.VbgSpielG.Betrieb
