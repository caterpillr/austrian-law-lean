import AustrianLawLean.SbgLTWO.Waehlerverzeichnis
import AustrianLawLean.Wahlen.Wahlkarte

/-!
# Salzburger Landtagswahlordnung 1998: Wahlkarte, Briefwahl und Stimmabgabe (§§ 33 bis 36, 54, 54a, 55, 60, 64)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht am 31. Dezember 2026 (Gesetzesnummer `10001107`), CC BY 4.0, und die ab 1. Jänner 2027 geltende
Fassung nach LGBl. Nr. 142/2026. Dokumentnummern: § 33 `LSB40026600`, § 34 `LSB40026601`, § 35 `LSB40026602`, § 36
`LSB40026603`, § 54 `LSB40026617`, § 54a `LSB40026618`, § 55 `LSB40026619`, § 60 `LSB40026623`, § 64 `LSB40026627`.

Zitate (wörtlich):
* **§ 34 Abs 1:** „Wahlberechtigte, die voraussichtlich am Wahltag verhindert sein werden, ihre Stimme vor der zuständigen Wahlbehörde abzugeben, etwa wegen Ortsabwesenheit, aus gesundheitlichen Gründen oder wegen Aufenthalts im Ausland, haben Anspruch auf Ausstellung einer Wahlkarte.“
* **§ 35 Abs 1 Satz 2 und 3:** „Eine telefonische Beantragung ist nicht zulässig. Der Antrag muss spätestens am 3. Tag vor dem Wahltag während der Amtsstunden bei der zuständigen Behörde einlangen.“
* **§ 35 Abs 6 Satz 1:** „Duplikate für abhanden gekommene Wahlkarten dürfen von der Gemeinde nicht ausgefolgt werden.“
* **§ 35 Abs 7 Satz 2:** „Gegen die Verweigerung einer Wahlkarte steht ein Rechtsmittel nicht zu.“
* **§ 54a Abs 4 Z 6 (Fassung bis 2026):** „sich ein Stimmzettel zwar in der Wahlkarte, nicht aber im Wahlkuvert befindet.“
* **§ 54a Abs 2 letzter Satz (Fassung bis 2026):** „Die Kosten für eine Übersendung der Wahlkarte an die Gemeindewahlbehörde im Postweg hat das Land zu tragen.“
* **§ 64 Abs 1 Satz 1:** „Wählen mit Wahlkarte ist vor Wahlbehörden jener Gemeinde möglich, in der die Wahlkarte ausgestellt wurde.“

## Befunde

* **Die Nichtigkeitsgründe der Briefwahl ändern sich 2027** (`briefwahl`). Neu sind die nicht zugeklebte Wahlkarte (Z 2) und
  die nicht erkennbaren Wählerdaten (Z 4). Der bisherige Grund ‚loser Stimmzettel in der Wahlkarte‘
  (Z 6) steht nicht mehr in der Aufzählung (`loser_stimmzettel_nur_bis_2026`). Ob ein loser Stimmzettel dann mitgezählt wird,
  regelt § 54a nicht; das Modell sagt nur, dass er nach Abs 4 nicht mehr nichtig macht. Ein leeres Kuvert ist aber eine
  ungültige Stimme (§ 74 Abs 2, `Stimmzettel.kuvert`).
* **Kuvert offen, Wahlkarte zu** (ab 2027): § 54a Abs 2 verlangt, das Wahlkuvert „zu verschließen“, § 58 Abs 1 druckt auf die
  Lasche *Bitte dieses Kuvert nicht zukleben!* (LGBl. Nr. 142/2026): Verschlossen wird also ohne Klebstoff. Die Wahlkarte muss dagegen zugeklebt sein
  (§ 54a Abs 4 Z 2).
* **Portokosten:** Bisher trägt das Land die Kosten der Übersendung der Wahlkarte im Postweg; ab 2027 leistet es den
  Gemeinden 3,90 Euro je ausgestellter Wahlkarte, mit Anpassung bei mehr als 5 Prozent Indexänderung.
* **Rückporto** (`rueckportoLand`): Der Satz, nach dem das Land das Porto für die Rücksendung an die Gemeinde trägt, entfällt
  2027. Wer es dann trägt, sagt § 54a nicht.
* **Wahllokal:** Mit Wahlkarte kann man nur vor Wahlbehörden der ausstellenden Gemeinde wählen; anderswo bleibt die
  Briefwahl; ausgenommen ist eine Wahlkarte nach § 34 Abs 3 vor einer besonderen Wahlbehörde (`wahlkarte_im_lokal`).

## Geltungsbeginn

Dokumentnummern dazu: § 113 `LSB40027532`.

Modelliert ist die ab 1. Dezember 2022 geltende Fassung (LGBl. Nr. 98/2022, § 113 Abs 5: „treten mit dem auf die Kundmachung
dieses Gesetzes folgenden Monatsersten in Kraft“) und die ab 1. Jänner 2027 geltende (§ 113 Abs 7, LGBl. Nr. 142/2026, ohne
Übergangsbestimmung). `anspruch`, `antragZulaessig`, `duplikatMoeglich`, `rueckportoLand` und `briefwahl` liefern für frühere Tage keine
Antwort (`abGeltungsbeginn`); die übrigen Definitionen gelten nur für diesen Zeitraum. Fristen aus dem Frühjahr 2020 liegen vor diesem Zeitraum.

## Annahmen (Lesarten)

(1) „Am 3. Tag vor dem Wahltag“ ist der Wahltag minus drei Kalendertage (bei einem Sonntag als Wahltag der Donnerstag);
§ 110 Abs 1 schiebt nichts. (2) Die Fassung richtet sich nach dem Tag der Handlung, bei der Briefwahl nach dem Wahltag
(§ 113 Abs 7 ohne Übergangsregel).

## Rechtsprechung

Eine Suche im RIS nach dem Titel des Gesetzes (VwGH, Landesverwaltungsgerichte, VfGH; 31. 12. 2026) fand keinen Rechtssatz zu
diesen Bestimmungen.

## Nicht modelliert

Die Form der Wahlkarte (§ 35 Abs 3, Anlage 2), Zustellarten und Übernahmebestätigungen (§ 35 Abs 5), Wahlsprengel und
besondere Wahlbehörden (§§ 66, 67), Zählung und Aufbewahrung der Wahlkarten (§§ 36 Abs 2 und 3, 54a Abs 3 und 5 bis 7,
82a), Stimmzettel-Schablonen, § 36 Abs 4 und 5 (ab 2027), Zahl und Entsendung der Wahlzeugen (§ 55 Abs 1), § 64 Abs 3,
die Ausweise und Angaben beim Antrag (§ 35 Abs 1 und 2), § 34 Abs 4 (ab 2027).
-/

/-! ## Stellen ohne Modell

@nicht-modelliert p33/abs1: Ort der Stimmabgabe, Grundsatz
@nicht-modelliert p33/abs3: entfallen
@nicht-modelliert p35/abs1/satz4-8: Nachweis der Identität und Ermächtigung der Gemeinde, keine Frist
@nicht-modelliert p35/abs2/satz1: Inhalt des Ersuchens um die besondere Wahlbehörde
@nicht-modelliert p35/abs3: Form der Wahlkarte
@nicht-modelliert p35/abs4: Ausfolgung von Stimmzettel und Wahlkuvert mit der Wahlkarte
@nicht-modelliert p35/abs5: Zustellarten und Übernahmebestätigungen
@nicht-modelliert p35/abs6/satz4-5: Vermerk und Akt bei unbrauchbarer Wahlkarte
@nicht-modelliert p35/abs7: Verständigung bei Verweigerung; kein Rechtsmittel (kein Verfahren zu rechnen)
@nicht-modelliert p35/abs8: Verständigung und amtswegige Zusendung für Wahlberechtigte im Ausland
@nicht-modelliert p36/abs1/satz1: Vermerk im Wählerverzeichnis
@nicht-modelliert p36/abs1/satz3: Glaubhaftmachung der Identität
@nicht-modelliert p36/abs2-3: Mitteilungen zwischen den Behörden
@nicht-modelliert p54/t1/satz1: Wahlzeit sichert die Ausübung; Wertung der Gemeindewahlbehörde
@nicht-modelliert p54a/abs1: Briefwahl als Weg, unmittelbar nach Erhalt möglich
@nicht-modelliert p54a/abs2/satz1-2: Ablauf des Ausfüllens und der Erklärung; die Folgen stehen in Abs 4
@nicht-modelliert p54a/abs2/satz5: Überbringer zulässig
@nicht-modelliert p54a/abs3: Weiterleitung und Niederschriften der Wahlbehörden
@nicht-modelliert p54a/abs5: Erfassung und Verwahrung durch den Gemeindewahlleiter
@nicht-modelliert p55/abs1/satz3: Lichtbildausweis
@nicht-modelliert p55/abs2-3: Wahlzeugen bei der besonderen Wahlbehörde, Rechte und Verschwiegenheit
@nicht-modelliert p60/abs1/satz1: persönliche Stimmabgabe und Hilfsmittel
@nicht-modelliert p60/abs1/satz3: nur eine Person in der Wahlzelle
@nicht-modelliert p60/abs3: Entscheidung im Zweifelsfall und Niederschrift
@nicht-modelliert p60/abs4: Verweis auf die besondere Regel für Heime und Kliniken
@nicht-modelliert p64/abs1/satz2: Urkunde zum Nachweis der Identität
@nicht-modelliert p64/abs2-5: Ablauf im Wahllokal und Verzeichnis der Wahlkartenwähler
-/

-- Modultabelle: §§ 34, 35, 36, 54, 54a, 55, 60, 64 Salzburger Landtagswahlordnung 1998 (Wahlkarte und Briefwahl, bis 2026 und ab 2027) | `loser_stimmzettel_nur_bis_2026`, `antrag_zu_spaet_nie`, `wahlkarte_im_lokal`

namespace AustrianLawLean.SbgLTWO.Wahlkarte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SbgLTWO.Verzeichnis

/-- `n` Kalendertage vor `d`. -/
def tageVor (d : Datum) : Nat → Datum
  | 0 => d
  | n + 1 => Datum.vortag (tageVor d n)

/-! ## § 34: Anspruch -/

/-- Die Gründe, aus denen jemand das Wahllokal nicht besuchen kann. -/
structure Lage where
  /-- Voraussichtlich verhindert, vor der zuständigen Wahlbehörde zu wählen (Ortsabwesenheit, Gesundheit, Ausland). -/
  verhindert : Wertung
  /-- Bettlägerig (Krankheit, Alter oder sonstige Gründe). -/
  bettlaegerig : Bool
  /-- In Gefangenenhaus, Strafvollzugsanstalt, Maßnahmenvollzug oder Haftraum untergebracht (erst ab 2027 genannt). -/
  inHaft : Bool
  /-- Besondere Wahlbehörde nach § 67 Abs 1 verfügbar. -/
  besondereWahlbehoerde : Bool
  /-- Ausübung nach § 66 (Pflegeeinrichtung, Kuranstalt, Krankenanstalt) kommt in Betracht. -/
  paragraph66 : Bool
  /-- Körper- oder Sinnesbehinderung: Ausfüllen des Stimmzettels, Unterschreiben auf der Wahlkarte oder Einlegen in das
  Kuvert ist ohne fremde Hilfe nicht möglich (Lesart: Eine der drei Handlungen genügt). -/
  brauchtHilfe : Bool

/-- § 34 Abs 2: Besuch des Wahllokals unmöglich, Besuch einer besonderen Wahlbehörde möglich und § 66 nicht einschlägig.
`tag` wählt die Fassung. -/
def besuchUnmoeglich (tag : Datum) (l : Lage) : Bool :=
  (l.bettlaegerig || (neu tag && l.inHaft)) && l.besondereWahlbehoerde && !l.paragraph66

/-- § 34 Abs 1 und 2: Anspruch auf eine Wahlkarte (die Art nach Abs 3 siehe `ausserhalbGemeinde`).

@key p34/abs1-2 -/
def anspruch (tag : Datum) (l : Lage) : Wertung :=
  if !abGeltungsbeginn tag then .offen else Wertung.oder l.verhindert (if besuchUnmoeglich tag l then .ja else .nein)

/-- § 34 Abs 3: Wahlkarte, mit der auch außerhalb der Gemeinde vor einer besonderen Wahlbehörde gewählt werden kann.

@key p34/abs3 -/
def ausserhalbGemeinde (tag : Datum) (l : Lage) : Bool := besuchUnmoeglich tag l && l.brauchtHilfe

/-- Muster: bettlägerig zuhause, besondere Wahlbehörde eingerichtet. -/
def musterLage : Lage :=
  { verhindert := .nein, bettlaegerig := true, inHaft := false, besondereWahlbehoerde := true, paragraph66 := false,
    brauchtHilfe := false }

example : anspruch ⟨2027, 3, 1⟩ musterLage = .ja ∧ ausserhalbGemeinde ⟨2027, 3, 1⟩ musterLage = false := by
  decide +kernel
example : ausserhalbGemeinde ⟨2027, 3, 1⟩ { musterLage with brauchtHilfe := true } = true := by decide +kernel
example : anspruch ⟨2027, 3, 1⟩ { musterLage with paragraph66 := true } = .nein := by decide +kernel
/-- Die Unterbringung in Haft zählt nach dem Wortlaut erst ab 2027 zu Abs 2. -/
example : anspruch ⟨2027, 3, 1⟩ { musterLage with bettlaegerig := false, inHaft := true } = .ja ∧
    anspruch ⟨2026, 3, 1⟩ { musterLage with bettlaegerig := false, inHaft := true } = .nein := by decide +kernel
/-- Wer voraussichtlich ortsabwesend ist, hat den Anspruch schon nach Abs 1. -/
example : anspruch ⟨2026, 3, 1⟩ { musterLage with verhindert := .ja, bettlaegerig := false } = .ja := by decide +kernel

/-! ## § 35: Antrag -/

/-- Wie der Antrag gestellt wird. -/
inductive Form where
  | schriftlich
  | muendlich
  | telefonisch
  deriving DecidableEq, Repr

/-- Ein Antrag auf eine Wahlkarte. -/
structure Kartenantrag where
  /-- Tag der Wahlausschreibung. -/
  ausschreibung : Datum
  /-- Form. -/
  form : Form
  /-- Tag des Einlangens. -/
  eingelangt : Datum
  /-- Während der Amtsstunden eingelangt. -/
  amtsstunden : Bool
  /-- Von einem Vertreter (etwa Erwachsenenvertreter) für die wahlberechtigte Person. -/
  durchVertreter : Bool
  /-- § 11 Abs 6: Die Landeswahlbehörde hat eine Überschreitung des Termins für zulässig erklärt (Verkehrsstörung oder sonst
  unabweisliche Gründe). -/
  ueberschreitungZugelassen : Bool

/-- § 35 Abs 1: so viele Tage vor dem Wahltag endet die Antragsfrist. -/
def antragTage : Nat := 3

/-- § 35 Abs 1: letzter Tag für den Antrag. -/
def antragBis (wahltag : Datum) : Datum := tageVor wahltag antragTage

/-- § 35 Abs 2: letzter Tag für das (auch nachträgliche) Ersuchen um den Besuch einer besonderen Wahlbehörde; es gilt derselbe Tag.

@key p35/abs2/satz2-3 -/
def ersuchenBis (wahltag : Datum) : Datum := antragBis wahltag

/-- Die Zeile für Salzburg in der Übersicht aller Länder (`Wahlen.Wahlkarte`) und die Frist hier sind dieselbe. -/
theorem antragBis_wie_uebersicht (wahltag : Datum) :
    Wahlen.Wahlkarte.fristen .salzburg = ⟨.tagVorAmtsstunden antragTage, .tagVorAmtsstunden antragTage, none⟩ ∧
      antragBis wahltag = tageVor wahltag antragTage := ⟨rfl, rfl⟩

/-- § 35 Abs 1: Ist der Antrag zulässig und rechtzeitig? Angenommen ist, dass er bei der zuständigen Gemeinde gestellt,
der Grund angegeben und die Identität nachgewiesen ist. Vor dem Tag der Wahlausschreibung ist er nicht möglich. Die Vertretungsregel steht erst in der Fassung 2027; davor ist sie
`offen`. Ein Antrag am letzten Tag außerhalb der Amtsstunden ist verspätet. Hat die Landeswahlbehörde eine Überschreitung für
zulässig erklärt (§ 11 Abs 6), ist ein verspäteter Antrag `offen`: Wie weit die Erklärung reicht, ist nicht modelliert. Eine Ausschreibung nach dem
Wahltag ist unmöglich: `offen`.

@key p35/abs1/satz1-3 -/
def antragZulaessig (wahltag : Datum) (a : Kartenantrag) : Wertung :=
  if !abGeltungsbeginn wahltag || Datum.lt wahltag a.ausschreibung then .offen
  else if a.form = .telefonisch then .nein
  else if Datum.lt a.eingelangt a.ausschreibung then .nein
  else if Datum.lt (antragBis wahltag) a.eingelangt ∨ (a.eingelangt = antragBis wahltag ∧ a.amtsstunden = false) then
    (if a.ueberschreitungZugelassen then .offen else .nein)
  else if a.durchVertreter then (if neu a.eingelangt then .nein else .offen)
  else .ja

/-- Nach dem dritten Tag vor dem Wahltag ist kein Antrag mehr zulässig, gleich in welcher Form, außer die
Landeswahlbehörde hat eine Überschreitung zugelassen (§ 11 Abs 6, Voraussetzung `hz`). -/
theorem antrag_zu_spaet_nie (wahltag : Datum) (a : Kartenantrag)
    (h : Datum.lt (antragBis wahltag) a.eingelangt = true) (hz : a.ueberschreitungZugelassen = false) :
    antragZulaessig wahltag a ≠ .ja := by
  unfold antragZulaessig
  rw [ite_eq_left (Or.inl h), hz]
  repeat' split
  all_goals first | decide | contradiction

/-- Muster: Wahltag Sonntag, 11. April 2027; schriftlich am Donnerstag, 8. April, in den Amtsstunden. -/
def musterKartenantrag : Kartenantrag :=
  { ausschreibung := ⟨2027, 1, 15⟩, form := .schriftlich, eingelangt := ⟨2027, 4, 8⟩, amtsstunden := true, durchVertreter := false, ueberschreitungZugelassen := false }

example : antragBis ⟨2027, 4, 11⟩ = ⟨2027, 4, 8⟩ ∧ ersuchenBis ⟨2027, 4, 11⟩ = ⟨2027, 4, 8⟩ := by decide +kernel
/-- Eine Ausschreibung nach dem Wahltag ist unmöglich. -/
example : antragZulaessig ⟨2027, 4, 11⟩ { musterKartenantrag with ausschreibung := ⟨2027, 4, 12⟩ } = .offen ∧
    antragZulaessig ⟨2027, 4, 11⟩ { musterKartenantrag with ausschreibung := ⟨2027, 4, 11⟩ } = .nein := by decide +kernel
example : antragZulaessig ⟨2027, 4, 11⟩ musterKartenantrag = .ja := by decide +kernel
example : antragZulaessig ⟨2027, 4, 11⟩ { musterKartenantrag with eingelangt := ⟨2027, 4, 9⟩ } = .nein := by
  decide +kernel
example : antragZulaessig ⟨2027, 4, 11⟩ { musterKartenantrag with amtsstunden := false } = .nein := by decide +kernel
/-- Mit der Erklärung nach § 11 Abs 6 steht ein verspäteter Antrag nicht fest als unzulässig. -/
example : antragZulaessig ⟨2027, 4, 11⟩
    { musterKartenantrag with eingelangt := ⟨2027, 4, 9⟩, ueberschreitungZugelassen := true } = .offen := by
  decide +kernel
example : antragZulaessig ⟨2027, 4, 11⟩ { musterKartenantrag with form := .telefonisch } = .nein := by decide +kernel
example : antragZulaessig ⟨2027, 4, 11⟩ { musterKartenantrag with eingelangt := ⟨2027, 1, 14⟩ } = .nein ∧
    antragZulaessig ⟨2027, 4, 11⟩ { musterKartenantrag with eingelangt := ⟨2027, 1, 15⟩ } = .ja := by decide +kernel
example : antragZulaessig ⟨2027, 4, 11⟩ { musterKartenantrag with durchVertreter := true } = .nein := by
  decide +kernel
example : antragZulaessig ⟨2026, 4, 12⟩
    { musterKartenantrag with ausschreibung := ⟨2026, 1, 15⟩, eingelangt := ⟨2026, 4, 1⟩, durchVertreter := true } = .offen := by decide +kernel

/-! ## § 35 Abs 6, 7 und 9; § 36 -/

/-- Zustand einer ausgefolgten Wahlkarte, für die ein Ersatz gewünscht wird. -/
structure Karte where
  /-- Abhanden gekommen (verloren, gestohlen). -/
  abhanden : Bool
  /-- Unbrauchbar geworden. -/
  unbrauchbar : Bool
  /-- Schon zugeklebt. -/
  zugeklebt : Bool
  /-- Eidesstattliche Erklärung schon unterschrieben. -/
  unterschrieben : Bool
  /-- An die Gemeinde zurückgegeben. -/
  zurueckgegeben : Bool

/-- § 35 Abs 6: Darf die Gemeinde ein Duplikat ausstellen? Eine Befugnis („kann“), keine Pflicht.

@key p35/abs6/satz1-3 -/
def duplikatMoeglich (wahltag : Datum) (k : Karte) : Option Bool :=
  if !abGeltungsbeginn wahltag then none
  else some (!k.abhanden && k.unbrauchbar && !k.zugeklebt && !k.unterschrieben && k.zurueckgegeben)

/-- Für eine verlorene Wahlkarte gibt es nie ein Duplikat. -/
theorem kein_duplikat_bei_verlust (wahltag : Datum) (k : Karte) (h : k.abhanden = true) :
    duplikatMoeglich wahltag k ≠ some true := by
  simp [duplikatMoeglich, h]

/-- Muster: verschrieben, noch offen, zurückgebracht. -/
def musterKarte : Karte :=
  { abhanden := false, unbrauchbar := true, zugeklebt := false, unterschrieben := false, zurueckgegeben := true }

example : duplikatMoeglich ⟨2027, 4, 11⟩ musterKarte = some true := by decide +kernel
example : duplikatMoeglich ⟨2027, 4, 11⟩ { musterKarte with zugeklebt := true } = some false := by decide +kernel
example : duplikatMoeglich ⟨2027, 4, 11⟩ { musterKarte with unterschrieben := true } = some false := by decide +kernel
example : duplikatMoeglich ⟨2022, 11, 30⟩ musterKarte = none := by decide +kernel

/-- § 35 Abs 9 (ab 2027): Portokostenersatz des Landes an die Gemeinde in Cent je ausgestellter Wahlkarte. -/
def portoErsatzCent : Nat := 390

/-- § 35 Abs 9 (ab 2027): Was schuldet das Land für `karten` Wahlkarten? Vor 2027 nennt der Text keinen Pauschalbetrag
(`none`; damals trägt das Land die Kosten der Übersendung an den Antragsteller).

@key p35/abs9 -/
def portoErsatz (tag : Datum) (karten : Nat) : Option Nat := if neu tag then some (portoErsatzCent * karten) else none

/-- § 35 Abs 9 (ab 2027): Anzupassen ist, sobald sich der Index um mehr als 5 Prozent geändert hat. Eingabe in
Zehntelpunkten: Index der Bezugsgröße und aktueller Index. `none` bei einem Bezugsindex 0 (unmöglich). -/
def portoAnzupassen (bezug aktuell : Nat) : Option Bool :=
  if bezug = 0 then none else some (decide (105 * bezug < 100 * aktuell) || decide (100 * aktuell < 95 * bezug))

example : portoErsatz ⟨2027, 4, 1⟩ 1000 = some 390000 ∧ portoErsatz ⟨2026, 4, 1⟩ 1000 = none := by decide +kernel
example : portoAnzupassen 1000 1050 = some false ∧ portoAnzupassen 1000 1051 = some true ∧ portoAnzupassen 1000 950 = some false ∧
    portoAnzupassen 1000 949 = some true ∧ portoAnzupassen 0 5 = none := by decide

/-- § 54a Abs 2 letzter Satz: Trägt das Land das Porto für die Rücksendung an die Gemeinde? Der Satz entfällt 2027; dann
ist nichts angeordnet (`none`).

@key p54a/abs2/satz6 -/
def rueckportoLand (tag : Datum) : Option Bool := if !abGeltungsbeginn tag || neu tag then none else some true

example : rueckportoLand ⟨2026, 4, 1⟩ = some true ∧ rueckportoLand ⟨2027, 4, 1⟩ = none := by decide +kernel

/-- § 36 Abs 1: Auskunft, ob eine Wahlkarte ausgestellt wurde, bis zum 29. Tag nach dem Wahltag.

@key p36/abs1/satz2 -/
def auskunftBis (wahltag : Datum) : Datum := tageNach wahltag 29

example : auskunftBis ⟨2027, 4, 11⟩ = ⟨2027, 5, 10⟩ := by decide +kernel

/-! ## § 54 und § 64: wo und bis wann mit Wahlkarte gewählt werden kann -/

/-- § 54 Satz 2: Das Ende der Wahlzeit darf nicht später als 17:00 Uhr liegen (Minuten seit Mitternacht).

@key p54/t1/satz2 -/
def wahlzeitEndeZulaessig (minute : Nat) : Bool := decide (minute ≤ 17 * 60)

/-- § 54 Satz 3 und 4: Die besondere Wahlbehörde endet eine Stunde vor der feststellenden Wahlbehörde (Satz 4: vor dem Wahllokal für
Wahlkartenwähler). `none`, wenn das angegebene Ende keine volle Stunde nach Mitternacht liegt.

@key p54/t1/satz3-4 -/
def endeBesondere (endeFeststellend : Nat) : Option Nat := if endeFeststellend < 60 then none else some (endeFeststellend - 60)

example : wahlzeitEndeZulaessig 1020 = true ∧ wahlzeitEndeZulaessig 1021 = false ∧ endeBesondere 960 = some 900 ∧ endeBesondere 60 = some 0 ∧
    endeBesondere 59 = none := by decide

/-- § 33 Abs 2 und § 64 Abs 1: Mit Wahlkarte im Wahllokal wählen. `gemeindeDerAusstellung`: das Lokal liegt in der
ausstellenden Gemeinde; `besondere`: Wahlkarte nach § 34 Abs 3 vor einer besonderen Wahlbehörde.

@key p33/abs2, p64/abs1/satz1, p64/abs1/satz3 -/
def stimmeImLokal (gemeindeDerAusstellung besondere : Bool) (karteNachAbs3 : Bool) : Bool :=
  gemeindeDerAusstellung || (karteNachAbs3 && besondere)

/-- Außerhalb der ausstellenden Gemeinde geht es nur mit der Karte nach § 34 Abs 3 vor einer besonderen Wahlbehörde. -/
theorem wahlkarte_im_lokal (besondere karte : Bool) :
    stimmeImLokal false besondere karte = true ↔ karte = true ∧ besondere = true := by
  cases besondere <;> cases karte <;> decide

/-! ## § 54a: Briefwahl -/

/-- Der Zustand einer eingelangten Wahlkarte. -/
structure Sendung where
  /-- Eidesstattliche Erklärung abgegeben, und nicht nachweislich durch jemand anderen. -/
  erklaerung : Bool
  /-- Zugeklebt. -/
  zugeklebt : Bool
  /-- So beschädigt, dass ein missbräuchliches Entnehmen oder Zurücklegen nicht ausgeschlossen werden kann. -/
  beschaedigt : Bool
  /-- Wählerdaten auf der Karte erkennbar. -/
  datenErkennbar : Bool
  /-- Spätestens beim Schließen des letzten Wahllokals bei der Gemeindewahlbehörde oder in einem Wahllokal. -/
  rechtzeitig : Bool
  /-- Zahl der amtlichen Wahlkuverts in der Karte. -/
  amtlicheKuverts : Nat
  /-- Zahl anderer (nicht amtlicher) Kuverts in der Karte. -/
  andereKuverts : Nat
  /-- Das Wahlkuvert ist (über den amtlichen Aufdruck hinaus) beschriftet. -/
  kuvertBeschriftet : Bool
  /-- Ein Stimmzettel liegt in der Karte, aber nicht im Wahlkuvert. -/
  loserStimmzettel : Bool

/-- Nichtigkeitsgründe nach § 54a Abs 4 bis 2026 (Z 1 bis 7). -/
def nichtigAlt (s : Sendung) : Bool :=
  !s.erklaerung || s.beschaedigt || (s.amtlicheKuverts + s.andereKuverts != 1) ||
    (s.amtlicheKuverts == 0 && s.andereKuverts != 0) || s.kuvertBeschriftet || s.loserStimmzettel || !s.rechtzeitig

/-- Nichtigkeitsgründe nach § 54a Abs 4 in der Fassung 2027 (Z 1 bis 9). -/
def nichtigNeu (s : Sendung) : Bool :=
  !s.erklaerung || !s.zugeklebt || s.beschaedigt || !s.datenErkennbar || !s.rechtzeitig ||
    (s.amtlicheKuverts != 1) || s.kuvertBeschriftet

/-- § 54a Abs 4: Ist die Stimmabgabe mittels Briefwahl nichtig? Die Fassung richtet sich nach dem Wahltag. Liegt ab 2027 neben
dem einen amtlichen Wahlkuvert ein fremdes in der Karte, ist das offen (`none`): Z 7 greift nur ohne amtliches Kuvert, und ob
Z 8 ein fremdes mitzählt, sagt der Wortlaut nicht.

@key p54a/abs4, p54a/abs2/satz3-4 -/
def briefwahl (wahltag : Datum) (s : Sendung) : Option Bool :=
  if !abGeltungsbeginn wahltag then none
  else if !neu wahltag then some (nichtigAlt s)
  else if nichtigNeu s then some true
  else if s.andereKuverts != 0 then none else some false

/-- Muster: ordnungsgemäße Sendung. -/
def musterSendung : Sendung :=
  { erklaerung := true, zugeklebt := true, beschaedigt := false, datenErkennbar := true, rechtzeitig := true,
    amtlicheKuverts := 1, andereKuverts := 0, kuvertBeschriftet := false, loserStimmzettel := false }

example : briefwahl ⟨2027, 4, 11⟩ musterSendung = some false ∧ briefwahl ⟨2026, 4, 12⟩ musterSendung = some false := by
  decide +kernel
example : briefwahl ⟨2027, 4, 11⟩ { musterSendung with andereKuverts := 1 } = none ∧
    briefwahl ⟨2026, 4, 12⟩ { musterSendung with andereKuverts := 1 } = some true := by decide +kernel
example : briefwahl ⟨2027, 4, 11⟩ { musterSendung with rechtzeitig := false } = true := by decide +kernel
example : briefwahl ⟨2027, 4, 11⟩ { musterSendung with amtlicheKuverts := 2 } = true := by decide +kernel
example : briefwahl ⟨2027, 4, 11⟩ { musterSendung with amtlicheKuverts := 0, andereKuverts := 1 } = true := by
  decide +kernel
example : briefwahl ⟨2027, 4, 11⟩ { musterSendung with kuvertBeschriftet := true } = true := by decide +kernel
example : briefwahl ⟨2027, 4, 11⟩ { musterSendung with erklaerung := false } = true := by decide +kernel

/-- Die offene Wahlkarte und die unlesbaren Daten sind nach dem Wortlaut erst ab 2027 eigene Gründe. -/
theorem neue_gruende_ab_2027 :
    briefwahl ⟨2027, 4, 11⟩ { musterSendung with zugeklebt := false } = true ∧
    briefwahl ⟨2026, 4, 12⟩ { musterSendung with zugeklebt := false } = false ∧
    briefwahl ⟨2027, 4, 11⟩ { musterSendung with datenErkennbar := false } = true ∧
    briefwahl ⟨2026, 4, 12⟩ { musterSendung with datenErkennbar := false } = false := by decide +kernel

/-- Der lose Stimmzettel macht nur bis 2026 nichtig. -/
theorem loser_stimmzettel_nur_bis_2026 :
    briefwahl ⟨2026, 4, 12⟩ { musterSendung with loserStimmzettel := true } = true ∧
    briefwahl ⟨2027, 4, 11⟩ { musterSendung with loserStimmzettel := true } = false := by decide +kernel

/-! ## § 55 Abs 4, § 60: Wahlzeugen und Begleitpersonen -/

/-- § 55 Abs 1: letzter Tag der Namhaftmachung der Wahlzeugen. Überschreitung nach § 11 Abs 6 möglich (nicht berücksichtigt).

@key p55/abs1/satz2 -/
def wahlzeugenBis (stichtag : Datum) : Datum := tageNach stichtag 42

/-- § 55 Abs 1 Satz 1: Wahlzeugen je Partei und Wahllokal.

@key p55/abs1/satz1 -/
def wahlzeugenJeLokal : Nat := 2

/-- § 55 Abs 4: Höchstmaß der Ersatzfreiheitsstrafe in Tagen (eine Woche). -/
def wahlzeugenErsatzMaxTage : Nat := 7

/-- § 55 Abs 4: Höchststrafe in Cent für das Weiterleiten von Ergebnissen vor Schließen des letzten Wahllokals.

@key p55/abs4 -/
def wahlzeugenStrafeMaxCent : Nat := 100000

example : wahlzeugenBis ⟨2027, 3, 1⟩ = ⟨2027, 4, 12⟩ := by decide +kernel

/-- § 60 Abs 1 und 2: Darf eine Begleitperson in die Wahlzelle? `behindert`: Ausfüllen ohne fremde Hilfe nicht zumutbar;
`bestaetigt`: die Person hat sie selbst ausgewählt und gegenüber dem Wahlleiter bestätigt.

@key p60/abs1/satz2, p60/abs2 -/
def begleitpersonZulaessig (behindert bestaetigt : Bool) : Bool := behindert && bestaetigt

example : begleitpersonZulaessig true true = true ∧ begleitpersonZulaessig true false = false ∧
    begleitpersonZulaessig false true = false := by decide

example : wahlzeugenJeLokal = 2 ∧ wahlzeugenErsatzMaxTage = 7 := by decide

end AustrianLawLean.SbgLTWO.Wahlkarte
