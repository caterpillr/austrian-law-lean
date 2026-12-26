import AustrianLawLean.OoePolStG.Strafrahmen
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Polizeistrafgesetz: Anstand, Bettelei, Wegweisung, Lärm (§§ 1 bis 3)

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000161, Stand 25. Dezember 2026. § 1 `LOO40017867`, § 1a
`LOO40015452`, § 2 `LOO40015454`, § 3 `LOO40014521`. CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 1 Abs 2:** „Als Anstandsverletzung im Sinne des Abs. 1 ist jedes Verhalten in der Öffentlichkeit anzusehen, das einen
  groben Verstoß gegen die allgemein anerkannten Grundsätze der guten Sitte bildet.“
* **§ 1a Abs 1** (Auszug): „Wer in aufdringlicher oder aggressiver Weise, wie durch Anfassen oder unaufgefordertes Begleiten
  oder Beschimpfen, um Geld oder geldwerte Sachen an einem öffentlichen Ort bettelt oder von Ort zu Ort oder von Haus zu Haus
  umherzieht, um so zu betteln, oder gewerbsmäßig oder als Beteiligter einer organisierten Gruppe in dieser Weise bettelt“.
* **§ 1a Abs 2:** „Wer eine andere Person zum Betteln, in welcher Form auch immer, veranlasst oder ein solches Betteln
  organisiert, begeht eine Verwaltungsübertretung.“
* **§ 1a Abs 3:** „Wer eine unmündige minderjährige Person beim Betteln, in welcher Form auch immer, mitführt, begeht eine
  Verwaltungsübertretung.“
* **§ 1a Abs 5** (Auszug): „Bei Verwaltungsübertretungen nach Abs. 1 bis 4 ist jeweils auch der Versuch strafbar.“
* **§ 2 Abs 2** (Auszug): „Bei Personen, die offensichtlich zur Wahrnehmung einer Anweisung bzw. Abmahnung nicht fähig sind,
  entfallen diese Voraussetzungen vor einer solchen Wegweisung. Wer sich dieser Wegweisung widersetzt, begeht eine
  Verwaltungsübertretung.“
* **§ 3 Abs 2:** „Unter störendem Lärm sind alle wegen ihrer Dauer, Lautstärke oder Schallfrequenz für das menschliche
  Empfinden unangenehm in Erscheinung tretenden Geräusche zu verstehen.“
* **§ 3 Abs 3:** „Störender Lärm ist dann als ungebührlicherweise erregt anzusehen, wenn das Tun oder Unterlassen, das zur
  Erregung des Lärmes führt, gegen ein Verhalten verstößt, wie es im Zusammenleben mit anderen verlangt werden muß und jene
  Rücksichtnahme vermissen läßt, die die Umwelt verlangen kann.“

## Geltungsbeginn

§§ 1 und 3 werden für Tattage ab dem 1. Jänner 2014, §§ 1a und 2 ab dem 27. September 2014 beantwortet; davor `none`. § 1
hat seit dem 28. Juli 2017 die Fassung `LOO40017867`; die ältere (`LOO40014519`, im Abruf zum 1. Jänner 2016) hat denselben Text
der beiden Absätze.

## Rechtsprechung

* VfGH 30. 6. 2012, G132/11: Ein Antrag von Abgeordneten des Oö. Landtages gegen Bestimmungen über die Bettelei in
  Oberösterreich wurde abgewiesen (Leitsatz; die damalige Fassung, nicht die von 2014). Zum Tatbestand selbst keine
  Rechtssätze zur Fassung von 2014 gesichtet.
* VwGH 10. 9. 2025, Ra 2025/03/0048, zu § 1: »Das Tatbestandsmerkmal der Öffentlichkeit ist dann erfüllt, wenn die konkrete Möglichkeit der Kenntnisnahme über den Kreis der Beteiligten hinaus gegeben ist.« (ECLI:AT:VWGH:2025:RA2025030048.L01). So ist `oeffentlich` zu füllen.
* RIS-Judikatur zur Norm „Oö PolStG“ (25. Dezember 2026): VfGH 17, VwGH 102 Treffer, davon 100 abgerufen und nach den
  Paragraphen §§ 1, 1a, 3, 5, 6 und 10 gesichtet (Normangaben, Anfang der Rechtssätze); vieles betrifft die Prostitution nach
  dem früheren § 2 und ältere Fassungen.

## Befunde

* `organisieren_hoeher`: Wer andere zum Betteln veranlasst oder das Betteln organisiert, kann mit bis zu 14 500 Euro bestraft
  werden, die bettelnde Person selbst mit bis zu 720 Euro (mehr als das Zwanzigfache).
* `laerm_braucht_alle_drei`: Lärm ist nur strafbar, wenn er störend ist, gegen das verlangte Verhalten verstößt und die
  Rücksichtnahme vermissen lässt; ein Beispiel des § 3 Abs 4 (Radio, laufender Motor) ersetzt nichts davon.

## Nicht modelliert

* § 22 Abs 1 VStG: Ist die Tat auch gerichtlich strafbar (etwa §§ 83, 107, 111, 115 StGB), ist sie nur dann eine
  Verwaltungsübertretung, wenn eine Verwaltungsvorschrift das bestimmt; die Funktionen nehmen an, dass das nicht der Fall ist.
* § 1a Abs 4 (Verordnung der Gemeinde): nur, ob entgegen einer solchen Verordnung gebettelt wird (Eingabe); ihre
  Voraussetzungen nicht. § 1b (Aufsichtsorgane), § 4 (Lärmschutzverordnungen der Gemeinden).
* § 2 Abs 1 (Anweisung): wie bei `WLSG.Tatbestaende.anweisungZulaessig`, aber ohne die erweiterte Fiktion; nicht eigens gerechnet.
  Gestraft wird nur das Widersetzen gegen die Wegweisung (§ 2 Abs 2).
* § 5 und § 6 (Tierhaltung) stehen in `OoePolStG.Tierhaltung`. §§ 9, 9a (Mitwirkung, Datenverarbeitung), § 11.
* Verschulden (§ 5 VStG), Strafbemessung und Verjährung (§§ 19, 31 VStG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 1a, 2 Abs 2, 3 Oö. PolStG: Anstand, Bettelei, Organisieren, Wegweisung, Lärm | `organisieren_hoeher`, `laerm_braucht_alle_drei`

namespace AustrianLawLean.OoePolStG.Tatbestaende

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
  AustrianLawLean.OoePolStG.Strafen

/-- Wertet `w` nur für Tattage ab `ab` (dem jeweiligen Geltungsbeginn) aus. -/
def seit {α : Type} (ab tat : Datum) (w : α) : Option α := if Datum.lt tat ab then none else some w

def giltAb2014 : Datum := ⟨2014, 1, 1⟩
def giltAbBettelei : Datum := ⟨2014, 9, 27⟩

/-- § 1 Abs 1 und 2: grober Verstoß gegen die guten Sitten in der Öffentlichkeit.

@key 10000161/p1/abs1
@key 10000161/p1/abs2 -/
def anstandsverletzung (tat : Datum) (oeffentlich : Bool) (groberVerstoss : Wertung) : Option Wertung :=
  seit giltAb2014 tat (und (ofBool oeffentlich) groberVerstoss)

/-- Sachverhalt nach § 1a Abs 1 bis 4. -/
structure Bettelei where
  /-- Die Person bettelt selbst um Geld oder geldwerte Sachen oder zieht zu diesem Zweck umher. -/
  betteltSelbst : Bool
  /-- An einem öffentlichen Ort, oder durch Umherziehen von Ort zu Ort oder Haus zu Haus. -/
  oeffentlichOderUmherziehend : Bool
  aufdringlichOderAggressiv : Wertung
  gewerbsmaessig : Wertung
  organisierteGruppe : Wertung
  /-- Geburtsdatum der beim Betteln mitgeführten Person; `none`: keine. -/
  mitgefuehrtGeboren : Option Datum
  veranlasstOderOrganisiert : Bool
  entgegenVerordnung : Bool

/-- § 1a Abs 1: aufdringliches, aggressives Betteln, Umherziehen um so zu betteln, gewerbsmäßig oder in organisierter Gruppe
„in dieser Weise“. **Lesart:** „in dieser Weise“ bezieht sich auf das aufdringliche oder aggressive Betteln, so dass Gewerbsmäßigkeit
und Gruppe das Merkmal aufdringlich oder aggressiv nicht ersetzen. Die Gegenlesart (Gewerbsmäßigkeit und Gruppe genügen allein)
ist in `abs1Weit` gerechnet; wo die beiden auseinandergehen, ist `abs1` offen.

@key 10000161/p1a/abs1 -/
def abs1Eng (b : Bettelei) : Wertung :=
  und (ofBool (b.betteltSelbst && b.oeffentlichOderUmherziehend)) b.aufdringlichOderAggressiv

/-- Gegenlesart zu § 1a Abs 1. -/
def abs1Weit (b : Bettelei) : Wertung :=
  und (ofBool (b.betteltSelbst && b.oeffentlichOderUmherziehend))
    (oder b.aufdringlichOderAggressiv (oder b.gewerbsmaessig b.organisierteGruppe))

/-- § 1a Abs 1: sicher ja bzw. nein nur, wo beide Lesarten übereinstimmen. -/
def abs1 (b : Bettelei) : Wertung := if abs1Eng b = abs1Weit b then abs1Eng b else .offen

/-- § 1a Abs 3: unmündige Person beim Betteln mitgeführt (unter 14, § 21 ABGB); ohne Betteln kein Mitführen „beim Betteln“.

@key 10000161/p1a/abs3 -/
def abs3 (tat : Datum) (b : Bettelei) : Bool :=
  match b.mitgefuehrtGeboren with
  | none => false
  | some g => b.betteltSelbst && !Datum.vollendetAmAnfang g tat 14

/-- Die Übertretung mit dem höchsten Rahmen, die erfüllt ist; `none`: nichts steht fest. -/
def betteleiRahmen (tat : Datum) (b : Bettelei) : Option (Option Landespolizeistrafrecht.Rahmen.Strafrahmen) :=
  seit giltAbBettelei tat
    (if b.veranlasstOderOrganisiert then some (strafrahmen .betteleiVeranlassen)
     else if abs1 b = .ja || abs3 tat b || b.entgegenVerordnung then some (strafrahmen .bettelei)
     else none)

/-- Ist eine der Übertretungen des § 1a Abs 1 bis 4 vollendet?

@key 10000161/p1a/abs2
@key 10000161/p1a/abs4 -/
def betteleiUebertretung (tat : Datum) (b : Bettelei) : Option Wertung :=
  seit giltAbBettelei tat
    (oder (oder (abs1 b) (ofBool (abs3 tat b))) (ofBool (b.veranlasstOderOrganisiert || b.entgegenVerordnung)))

/-- § 1a Abs 5: Strafbar ist die vollendete Übertretung oder ihr Versuch. `versucht`: eine der Taten nach Abs 1 bis 4 wurde
versucht, aber nicht vollendet (was ein Versuch ist, § 8 VStG, ist die Wertung).

@key 10000161/p1a/abs5 -/
def strafbarNach1a (tat : Datum) (b : Bettelei) (versucht : Wertung) : Option Wertung :=
  (betteleiUebertretung tat b).map fun vollendet => oder vollendet versucht

/-- § 10 Abs 1 lit b und c: Das Veranlassen und Organisieren hat einen mehr als zwanzigfachen Höchstbetrag. -/
theorem organisieren_hoeher :
    20 * (strafrahmen .bettelei).geldstrafeEuro < (strafrahmen .betteleiVeranlassen).geldstrafeEuro := by decide

/-- Stilles Betteln ohne Kind, ohne Organisation und ohne Verordnung ist keine Übertretung (ab 27. 9. 2014). -/
theorem ooe_stille_bettelei_keine (tat : Datum) (o : Bool) (h : Datum.lt tat giltAbBettelei = false) :
    betteleiUebertretung tat ⟨true, o, .nein, .nein, .nein, none, false, false⟩ = some .nein := by
  cases o <;> simp [betteleiUebertretung, seit, h, abs1, abs1Eng, abs1Weit, abs3, und, oder, ofBool]

/-- Gewerbsmäßig, aber still: offen (beide Lesarten); aufdringlich: ja; Organisieren: höherer Rahmen; vor dem 27. 9. 2014
nichts. -/
example :
    betteleiUebertretung ⟨2026, 1, 2⟩ ⟨true, true, .nein, .ja, .nein, none, false, false⟩ = some .offen ∧
    betteleiUebertretung ⟨2026, 1, 2⟩ ⟨true, true, .ja, .nein, .nein, none, false, false⟩ = some .ja ∧
    betteleiRahmen ⟨2026, 1, 2⟩ ⟨true, true, .nein, .nein, .nein, none, true, false⟩ = some (some ⟨14500, .wochen 6⟩) ∧
    betteleiRahmen ⟨2026, 1, 2⟩ ⟨true, true, .nein, .nein, .nein, some ⟨2015, 1, 1⟩, false, false⟩ = some (some ⟨720, .wochen 1⟩) ∧
    betteleiUebertretung ⟨2014, 9, 26⟩ ⟨true, true, .ja, .ja, .ja, none, true, true⟩ = none := by decide +kernel

/-- Ein Versuch ist auch ohne Vollendung strafbar. -/
example : strafbarNach1a ⟨2026, 1, 2⟩ ⟨true, true, .nein, .nein, .nein, none, false, false⟩ .ja = some .ja ∧
    strafbarNach1a ⟨2026, 1, 2⟩ ⟨true, true, .nein, .nein, .nein, none, false, false⟩ .nein = some .nein := by decide +kernel

/-- § 2 Abs 2: Strafbar ist das Widersetzen gegen die Wegweisung. Sie setzt ein Verhalten nach Abs 1 voraus
(`verhaltenNachAbs1`: in unzumutbarer Weise belästigen, den Zugang behindern oder den Gebrauch unzumutbar beeinträchtigen) und,
außer bei offensichtlich zur Wahrnehmung unfähigen Personen, Anweisung, Abmahnung und Nichtbefolgung.

@key 10000161/p2/abs2

@nicht-modelliert 10000161/p2/abs1: Befugnis der Organe zur Anweisung, keine Übertretung; dieses Modul rechnet Tatbestände -/
def wegweisungWiderstand (tat : Datum) (verhaltenNachAbs1 : Wertung)
    (angewiesen abgemahnt nichtBefolgt wahrnehmungsunfaehig widersetzt : Bool) : Option Wertung :=
  seit giltAbBettelei tat (und verhaltenNachAbs1
    (ofBool ((wahrnehmungsunfaehig || (angewiesen && abgemahnt && nichtBefolgt)) && widersetzt)))

example : wegweisungWiderstand ⟨2026, 1, 2⟩ .ja true false true false true = some .nein ∧
    wegweisungWiderstand ⟨2026, 1, 2⟩ .ja true true true false true = some .ja ∧
    wegweisungWiderstand ⟨2026, 1, 2⟩ .ja false false false true true = some .ja ∧
    wegweisungWiderstand ⟨2026, 1, 2⟩ .nein false false false true true = some .nein ∧
    wegweisungWiderstand ⟨2026, 1, 2⟩ .ja true true true false false = some .nein := by decide +kernel

/-- § 3 Abs 1 bis 3: störender Lärm (Dauer, Lautstärke oder Frequenz) und ungebührlich erregt (Verstoß gegen das im
Zusammenleben verlangte Verhalten **und** Mangel an Rücksichtnahme).

@key 10000161/p3/abs1
@key 10000161/p3/abs2
@key 10000161/p3/abs3 -/
def laerm (tat : Datum) (unangenehm verstossGegenZusammenleben ruecksichtslos : Wertung) : Option Wertung :=
  seit giltAb2014 tat (und unangenehm (und verstossGegenZusammenleben ruecksichtslos))

/-- Alle drei Merkmale sind nötig: Fehlt der störende Lärm, der Verstoß gegen das verlangte Verhalten oder der Mangel an
Rücksichtnahme, liegt keine Übertretung vor. Die Beispiele des § 3 Abs 4 (laufender Motor, Hupe, Radio) gelten nur, „Soweit
dadurch ungebührlicherweise störender Lärm erregt wird“, ändern an dieser Prüfung also nichts.

@key 10000161/p3/abs4 -/
theorem laerm_braucht_alle_drei (tat : Datum) (x y : Wertung) (h : Datum.lt tat giltAb2014 = false) :
    laerm tat .nein x y = some .nein ∧ laerm tat x .nein y = some .nein ∧ laerm tat x y .nein = some .nein := by
  cases x <;> cases y <;> simp [laerm, seit, h, und]

example : laerm ⟨2026, 1, 2⟩ .ja .ja .ja = some .ja ∧ laerm ⟨2026, 1, 2⟩ .ja .nein .ja = some .nein ∧
    laerm ⟨2013, 12, 31⟩ .ja .ja .ja = none ∧ anstandsverletzung ⟨2026, 1, 2⟩ true .offen = some .offen ∧
    anstandsverletzung ⟨2026, 1, 2⟩ false .ja = some .nein := by decide +kernel

/-- § 4 Abs 1: Die Gemeinde kann durch Verordnung Geräte zeitlich und örtlich beschränken. -/
def gemeindeDarfLaermBeschraenken : Bool := true

/-- § 1a Abs 4: Die Gemeinde kann durch Verordnung weiteres Betteln an bestimmten öffentlichen Orten untersagen. -/
def gemeindeDarfBettelnBeschraenken : Bool := true

end AustrianLawLean.OoePolStG.Tatbestaende
