import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.VStG.Verjaehrung

/-!
# Landes- und Gemeindeabgaben, Kommunalsteuer (Artikel III, § 254 FinStrG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 254 `NOR40166776` (seit 30. Dezember 2014). Früher: `NOR12043287` (bis 25. März 2009), `NOR40104726` (bis 2010), `NOR40123267` (bis 14. Dezember 2012), `NOR40143701` (bis 2013), `NOR40148266` (bis 28. Februar 2014), `NOR40161313` (bis 29. Dezember 2014). § 29 `NOR40218770`. Verwaltungsstrafgesetz: § 31 `NOR40205633`, früher `NOR12066838` (1999 bis 25. März 2009), `NOR40104721` (bis 30. Juni 2013), `NOR40147716` (bis 2018). Kommunalsteuergesetz: § 15 `NOR40104707`, früher `NOR12052711` und `NOR40025066` (bis 25. März 2009).

* **§ 254 Abs 1:** „Für den Bereich des landesgesetzlichen und kommunalsteuerlichen Abgabenstrafrechts gelten § 29 sinngemäß und das Verwaltungsstrafgesetz 1991 – VStG, BGBl. Nr. 52/1991.“
* **§ 254 Abs 2:** „Abs. 1 gilt nicht für jene Fälle, in denen zur Durchführung des Strafverfahrens eine Finanzstrafbehörde des Bundes zuständig ist. In diesen Fällen gelten für das verwaltungsbehördliche und das verwaltungsgerichtliche Verfahren die verfahrensrechtlichen Bestimmungen des Art. I.“
* **§ 31 VStG:** Eine Verfolgungshandlung „binnen einer Frist von einem Jahr“ (Abs 1); „Die Verjährungsfrist beträgt drei Jahre“ (Abs 2).
* **§ 15 KommStG:** Wer die Kommunalsteuer „unter Verletzung einer abgabenrechtlichen Anzeige-, Offenlegungs- oder Wahrheitspflicht“ verkürzt, zahlt vorsätzlich „bis zum Zweifachen des verkürzten Betrages, höchstens aber 50.000 Euro“, fahrlässig „bis zum Einfachen des verkürzten Betrages, höchstens aber 25.000 Euro“ (Abs 1). „Die Ahndung der Verwaltungsübertretungen richtet sich nach dem Verwaltungsstrafgesetz 1991.“ (Abs 4).
* **Früher:** Bis 25. März 2009 galt die Frist des VStG „nur insoweit, als durch Landesgesetz nicht anderes bestimmt ist“. Von 26. März 2009 bis Ende 2013: „Die Verjährungsfrist gemäß § 31 Abs. 2 erster Satz VStG beträgt ein Jahr“ (Z 1); Sicherheitsleistung, Beschlagnahme und Organstrafverfügung (§§ 37, 39 und 50 VStG) „sind von den Organen der Gemeinden mit Ausnahme der Städte mit eigenem Statut nicht anzuwenden“ (Z 2); so auch schon der Text vor 2009 („Gemeinden ohne eigenes Statut“).

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm, § 254 (Justiz/VwGH/VfGH): 0/32/0, Rechtssätze und Entscheidungstexte zusammen; gelesen sind die Rechtssätze. Entscheidungen des Bundesfinanzgerichts (Findok) sind nicht abgefragt.

* **VwGH 97/13/0179:** Die Ahndung nach § 15 KommStG ist »Vollzug landesgesetzlichen Abgabenstrafrechtes im Sinne des § 254 Abs 1 FinStrG«, schon vor 2011, als der Text die Kommunalsteuer noch nicht nannte.
* **VwGH 2001/13/0064 und 99/13/0035** (§ 15 KommStG vor 2009): Verkürzt ist die Kommunalsteuer schon »durch das Unterbleiben ihrer Entrichtung in der geschuldeten Höhe mit dem Ablauf des Fälligkeitstages«. Die Frist läuft ab dem Ende der strafbaren Tätigkeit, nicht ab dem Entstehen der Steuerschuld.
* **VwGH 2011/05/0145:** Wer öffentlichen Grund ohne Bewilligung benützt (§ 16 Abs 2 Wiener Gebrauchsabgabegesetz), begeht keine Tat aus dem »Bereich des landesgesetzlichen Abgabenstrafrechts«; es gilt die allgemeine Frist. Wer die Gebrauchsabgabe verkürzt (§ 16 Abs 1), schon.
* **VwGH Ra 2021/15/0095:** »Die örtliche Zuständigkeit in diesen Strafsachen richtet sich somit nach § 27 VStG«; die Anzeige- oder Offenlegungspflicht ist »am Sitz der Abgabenbehörde zu erfüllen«.
* **VfGH B 552/94 und VwGH 2002/17/0062** (Recht vor 2009, Wien): Eine Anzeige nach der Landesabgabenordnung vor der ersten Verfolgungshandlung hebt die Strafe auf wie eine Selbstanzeige. Nach dem VwGH ist »bei Selbstberechnungsabgaben die Selbstanzeige durch bloße Entrichtung erstattet«, wenn Abgabe und Zeitraum angegeben sind.

**Materialien** (Auslegungshilfe): ErläutRV 38 BlgNR XXIV. GP zu Art 8: Für die strafbefreiende Selbstanzeige sei ‚im Bereich des landesgesetzlichen Abgabenstrafrechtes‘ eine einheitliche Regelung gewünscht. ErläutRV 24 BlgNR XXV. GP zu Z 15: ‚dass Selbstanzeigen betreffend landesabgabenrechtliche Verfehlungen bei den sachlich zuständigen Landesabgabenbehörden einzubringen sind‘. ErläutRV 2009 BlgNR XXIV. GP zu Art 11: ‚Die Z 1 und 4 des § 254 Abs. 1 können im Hinblick auf die in Art. 7 Z 14 vorgeschlagene Neufassung des § 31 VStG entfallen.‘

## Befunde

* **Landesabgaben und Kommunalsteuer sind keine Finanzvergehen, aber die Selbstanzeige des FinStrG gilt auch dort** (`landesabgaben_verfahren_und_selbstanzeige`). Bestraft wird im Verwaltungsstrafverfahren.
* **Die Selbstanzeige gehört zur Abgabenbehörde des Landes oder der Gemeinde, nicht zum Finanzamt** (`selbstanzeige_stelle_grenztage`). Das folgt aus dem Wort „sinngemäß“ und den Materialien.
* **Ein Jahr für die erste Verfolgungshandlung gilt bei hinterzogenen Landesabgaben durchgehend seit 1999, bei Übertretungen außerhalb des Abgabenstrafrechts erst seit 1. Juli 2013** (`verfolgungsfrist_grenztage`).
* **Verweis ins Leere, 1. Juli bis 31. Dezember 2013** (`strafbarkeit_zweites_halbjahr_2013`): § 254 Abs 1 Z 1 gab weiter für „§ 31 Abs. 2 erster Satz VStG“ ein Jahr vor. Seit 1. Juli 2013 steht dort aber keine Verfolgungsfrist mehr, sondern die Verjährung der Strafbarkeit mit drei Jahren.

## Auslegung

* **Zweites Halbjahr 2013:** Lesart 1: Die Verjährungsfrist des neuen § 31 Abs 2 VStG verkürzt sich auf ein Jahr. Lesart 2: Z 1 meinte die Verfolgungsfrist und ging ins Leere, es bleibt bei drei Jahren. Zwischen einem und drei Jahren `offen`. Eine Entscheidung dazu ist unter den gelesenen Rechtssätzen nicht.
* **Kommunalsteuer nicht rechtzeitig entrichtet oder erklärt, ohne sie zu verkürzen, vor dem 26. März 2009:** § 31 Abs 2 VStG gab ein Jahr bei „Gefährdung, Verkürzung oder Hinterziehung“ von Abgaben, sonst sechs Monate. Lesart 1: sechs Monate, weil nichts verkürzt oder hinterzogen ist. Lesart 2: ein Jahr, weil die Abgabe gefährdet war. Eine Entscheidung dazu ist nicht gefunden: `sechsOderZwoelf`.
* **Abweichendes Landesgesetz vor dem 26. März 2009 auch bei der Kommunalsteuer:** Der Vorbehalt galt für den ganzen „Bereich des landesgesetzlichen Abgabenstrafrechtes“, und dazu zählt VwGH 97/13/0179 auch § 15 KommStG. Ob ein Landesgesetz die Kommunalsteuer wirklich erfasste, ist Eingabe. Gegenlesart: Ein Landesgesetz kann von einem Bundesgesetz wie dem KommStG nicht abweichen.
* **§ 29 ohne „sinngemäß“** (26. März 2009 bis 14. Dezember 2012, 1. Jänner bis 28. Februar 2014): Lesart 1: Schon damals war die Landesabgabenbehörde gemeint, das Finanzamt hat mit der Abgabe nichts zu tun. Lesart 2: § 29 Abs 1 nennt wörtlich nur Finanz- und Zollbehörden. `offen`.
* **Selbstanzeige bei der falschen Stelle:** Das `nein` von `stelleRichtig` heißt nur, dass sie dort nicht einzubringen ist. Ob sie wirkt, sobald sie weitergeleitet ist, bleibt offen; bis dahin kann eine Verfolgungshandlung zuvorkommen.
* **Abgabenerhöhung (§ 29 Abs 6):** § 254 nimmt sie nicht aus. Ob sie bei einer Selbstanzeige aus Anlass einer Prüfung durch das Land oder die Gemeinde „sinngemäß“ gilt, ist hier nicht entschieden.
* **Kommunalsteuer vor 2011:** Das Modell folgt VwGH 97/13/0179.

## Zeitlicher Bereich

* `none` heißt: nicht gerechnet. Fristen gibt es für Tage seit 1. Jänner 1999. Der Tag ist jener, an dem das Recht gelten muss; ob eine neue Frist auch für ältere Taten gilt, sagt das Modell nicht.
* `hoechststrafeCent` gibt § 15 KommStG in der Fassung seit 26. März 2009 wieder; ältere Fassungen sind nicht verglichen.

## Nicht modelliert

* § 254 Abs 1 Z 3 und 4 in den Fassungen 2009 bis 2013 (§§ 51a Abs 5, 52b VStG; Wiederaufnahme eines eingestellten Verfahrens nur binnen eines Jahres).
* Wann eine Selbstanzeige wirkt (`Selbstanzeige`), das Verwaltungsstrafverfahren selbst (`VStG`), die Strafen der Landesabgabengesetze, Ersatzfreiheitsstrafen nach § 15 KommStG.
* Selbstanzeige nach den Landesabgabenordnungen vor dem 26. März 2009; Fristen, die ein Landesgesetz bis dahin anders festsetzte, sind Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 254 FinStrG, § 31 VStG, § 15 KommStG (Landes- und Gemeindeabgaben, Kommunalsteuer: Verfahren, Selbstanzeige, Verjährung, Strafhöhe), VwGH 97/13/0179, 2001/13/0064, 2011/05/0145, Ra 2021/15/0095 | `landesabgaben_verfahren_und_selbstanzeige`, `selbstanzeige_stelle_grenztage`, `verfolgungsfrist_grenztage`, `strafbarkeit_zweites_halbjahr_2013`, `parkgebuehr_verjaehrung`, `kommunalsteuer_strafe_beispiele`

namespace AustrianLawLean.FinStrG.Landesabgaben

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.FinStrG.Geltung (seit)

/-! ## Welche Regeln gelten (§ 254) -/

/-- Worum es bei der Tat geht. -/
inductive Tatart where
  /-- Verkürzung oder Hinterziehung einer Landes- oder Gemeindeabgabe, zum Beispiel der Parkgebühr. -/
  | landesabgabe
  /-- Verkürzung der Kommunalsteuer (§ 15 Abs 1 KommStG). -/
  | kommunalsteuer
  /-- Übrige Taten nach § 15 KommStG: nicht rechtzeitig entrichtet oder erklärt, seit 26. März 2009 auch Verstöße bei Büchern und Aufzeichnungen (Abs 2 und 3). -/
  | kommunalsteuerUebrige
  /-- Benützung ohne die nötige Bewilligung, auch wenn das Verbot in einem Abgabengesetz steht (VwGH 2011/05/0145). -/
  | fehlendeBewilligung
  /-- Für das Strafverfahren ist eine Finanzstrafbehörde des Bundes zuständig (Abs 2). -/
  | finanzstrafbehoerdeZustaendig
  deriving DecidableEq, Repr

/-- § 254 Abs 1 und 2: Gehört die Tat zum „Bereich des landesgesetzlichen und kommunalsteuerlichen Abgabenstrafrechts“, für den Abs 1 gilt? -/
def imBereich : Tatart → Bool
  | .landesabgabe | .kommunalsteuer | .kommunalsteuerUebrige => true
  | .fehlendeBewilligung | .finanzstrafbehoerdeZustaendig => false

/-- Nach welchem Gesetz das Strafverfahren läuft. -/
inductive Verfahrensrecht where
  /-- Verwaltungsstrafgesetz 1991. -/
  | vstg
  /-- Artikel I des Finanzstrafgesetzes. -/
  | finStrG
  deriving DecidableEq, Repr

/-- § 254 Abs 1 und 2, § 15 Abs 4 KommStG: das Verfahrensrecht. Eine fehlende Bewilligung ist eine gewöhnliche Verwaltungsübertretung; für sie gilt das VStG unmittelbar. -/
def verfahrensrecht : Tatart → Verfahrensrecht
  | .finanzstrafbehoerdeZustaendig => .finStrG
  | .landesabgabe | .kommunalsteuer | .kommunalsteuerUebrige | .fehlendeBewilligung => .vstg

/-- Erster Tag, an dem § 254 auf die Selbstanzeige nach § 29 verweist. -/
def paragraph29Seit : Datum := ⟨2009, 3, 26⟩

/-- § 254 Abs 1: Gibt es für die Tat eine Selbstanzeige nach § 29? Vor dem 26. März 2009 konnte nur das Landesrecht sie vorsehen (`offen`). Für die fehlende Bewilligung verweist nichts auf § 29. -/
def selbstanzeigeNach29 (tag : Datum) : Tatart → Wertung
  | .finanzstrafbehoerdeZustaendig => .ja
  | .fehlendeBewilligung => .nein
  | .landesabgabe | .kommunalsteuer | .kommunalsteuerUebrige => if Datum.lt tag paragraph29Seit then .offen else .ja

/-- Kommunalsteuer und Parkgebühr: Verwaltungsstrafverfahren und doch Selbstanzeige; Grenztag 26. März 2009. -/
theorem landesabgaben_verfahren_und_selbstanzeige :
    let s := selbstanzeigeNach29 ⟨2026, 12, 24⟩
    verfahrensrecht .kommunalsteuer = .vstg ∧ s .kommunalsteuer = .ja ∧ verfahrensrecht .kommunalsteuerUebrige = .vstg ∧ s .kommunalsteuerUebrige = .ja ∧ verfahrensrecht .landesabgabe = .vstg ∧ s .landesabgabe = .ja ∧ verfahrensrecht .fehlendeBewilligung = .vstg ∧ s .fehlendeBewilligung = .nein ∧
    verfahrensrecht .finanzstrafbehoerdeZustaendig = .finStrG ∧ s .finanzstrafbehoerdeZustaendig = .ja ∧
    selbstanzeigeNach29 ⟨2009, 3, 25⟩ .landesabgabe = .offen ∧ selbstanzeigeNach29 ⟨2009, 3, 26⟩ .landesabgabe = .ja ∧ selbstanzeigeNach29 ⟨2009, 3, 25⟩ .kommunalsteuer = .offen := by
  decide

/-! ## Wohin mit der Selbstanzeige (§ 254 Abs 1 mit § 29 Abs 1) -/

/-- Bei wem die Selbstanzeige eingebracht wird. -/
inductive Stelle where
  /-- Die Abgabenbehörde des Landes oder der Gemeinde, der die Abgabe zusteht. -/
  | landesabgabenbehoerde
  /-- Finanzamt, Zollamt Österreich oder Amt für Betrugsbekämpfung. -/
  | finanzverwaltungDesBundes
  deriving DecidableEq, Repr

/-- Gilt § 29 nach dem Text des § 254 an diesem Tag „sinngemäß“? 15. Dezember 2012 bis Ende 2013 und seit 1. März 2014. -/
def sinngemaess (tag : Datum) : Bool := seit .novelle2012 tag && !(seit .bundesfinanzgericht2014 tag && !seit .bfgVerhandlung2014 tag)

/-- § 254 Abs 1 mit § 29 Abs 1: Ist eine Selbstanzeige wegen einer Landes- oder Gemeindeabgabe oder der Kommunalsteuer bei dieser Stelle einzubringen? `none`, solange § 254 nicht auf § 29 verwies. -/
def stelleRichtig (tag : Datum) (s : Stelle) : Option Wertung :=
  if Datum.lt tag paragraph29Seit then none
  else some <| if sinngemaess tag then Wertung.ofBool (decide (s = .landesabgabenbehoerde)) else .offen

/-- Heute die Gemeinde, nicht das Finanzamt. Grenztage der Textfassungen mit und ohne „sinngemäß“. -/
theorem selbstanzeige_stelle_grenztage :
    stelleRichtig ⟨2026, 12, 24⟩ .landesabgabenbehoerde = some .ja ∧ stelleRichtig ⟨2026, 12, 24⟩ .finanzverwaltungDesBundes = some .nein ∧
    stelleRichtig ⟨2009, 3, 25⟩ .landesabgabenbehoerde = none ∧ stelleRichtig ⟨2009, 3, 26⟩ .landesabgabenbehoerde = some .offen ∧
    stelleRichtig ⟨2012, 12, 14⟩ .landesabgabenbehoerde = some .offen ∧ stelleRichtig ⟨2012, 12, 15⟩ .landesabgabenbehoerde = some .ja ∧
    stelleRichtig ⟨2013, 12, 31⟩ .finanzverwaltungDesBundes = some .nein ∧ stelleRichtig ⟨2014, 1, 1⟩ .finanzverwaltungDesBundes = some .offen ∧
    stelleRichtig ⟨2014, 2, 28⟩ .landesabgabenbehoerde = some .offen ∧ stelleRichtig ⟨2014, 3, 1⟩ .landesabgabenbehoerde = some .ja := by
  decide

/-! ## Verjährung (§ 31 VStG mit § 254) -/

/-- Erster Tag der neuen Verjährungsregeln in § 31 VStG. -/
def neueVerjaehrungSeit : Datum := ⟨2013, 7, 1⟩

/-- Die Frist für die erste Verfolgungshandlung. -/
inductive Verfolgungsfrist where
  | monate (n : Nat)
  /-- Nicht geklärt, ob sechs oder zwölf Monate (siehe Auslegung). -/
  | sechsOderZwoelf
  deriving DecidableEq, Repr

/-- § 31 VStG mit § 254 Abs 1: Binnen wie vieler Monate muss die erste Verfolgungshandlung gesetzt sein? `landesgesetz`: eine Frist in Monaten, die ein Landesgesetz für die Tat anders bestimmt; sie zählt nur bis 25. März 2009. `none`: vor 1999 nicht gerechnet oder Verfahren nach dem FinStrG (dort § 31 FinStrG). -/
def verfolgungsfrist (tag : Datum) (a : Tatart) (landesgesetz : Option Nat) : Option Verfolgungsfrist :=
  if Datum.lt tag ⟨1999, 1, 1⟩ || decide (a = .finanzstrafbehoerdeZustaendig) then none
  else some <|
    if !imBereich a then .monate (if Datum.lt tag neueVerjaehrungSeit then 6 else 12)
    else if !Datum.lt tag paragraph29Seit then .monate 12
    else match landesgesetz with
      | some n => .monate n
      | none => if a = .kommunalsteuerUebrige then .sechsOderZwoelf else .monate 12

/-- Abgabenverkürzung immer zwölf Monate, Übertretungen außerhalb des Abgabenstrafrechts bis 30. Juni 2013 sechs. Bis 25. März 2009 konnte ein Landesgesetz abweichen, und für die übrigen Taten bei der Kommunalsteuer ist die Frist nicht geklärt. -/
theorem verfolgungsfrist_grenztage :
    let f := fun (tag : Datum) (a : Tatart) => verfolgungsfrist tag a none
    f ⟨2026, 12, 24⟩ .landesabgabe = some (.monate 12) ∧ f ⟨2026, 12, 24⟩ .kommunalsteuer = some (.monate 12) ∧ f ⟨2026, 12, 24⟩ .kommunalsteuerUebrige = some (.monate 12) ∧ f ⟨2026, 12, 24⟩ .fehlendeBewilligung = some (.monate 12) ∧ f ⟨2026, 12, 24⟩ .finanzstrafbehoerdeZustaendig = none ∧
    f ⟨2013, 6, 30⟩ .landesabgabe = some (.monate 12) ∧ f ⟨2013, 6, 30⟩ .fehlendeBewilligung = some (.monate 6) ∧ f ⟨2013, 7, 1⟩ .fehlendeBewilligung = some (.monate 12) ∧
    f ⟨2009, 3, 25⟩ .landesabgabe = some (.monate 12) ∧ f ⟨2009, 3, 25⟩ .kommunalsteuer = some (.monate 12) ∧ f ⟨2009, 3, 25⟩ .kommunalsteuerUebrige = some .sechsOderZwoelf ∧ f ⟨2009, 3, 26⟩ .kommunalsteuerUebrige = some (.monate 12) ∧
    verfolgungsfrist ⟨2009, 3, 25⟩ .landesabgabe (some 24) = some (.monate 24) ∧ verfolgungsfrist ⟨2009, 3, 25⟩ .kommunalsteuerUebrige (some 24) = some (.monate 24) ∧ verfolgungsfrist ⟨2009, 3, 26⟩ .landesabgabe (some 24) = some (.monate 12) ∧ verfolgungsfrist ⟨2009, 3, 25⟩ .fehlendeBewilligung (some 24) = some (.monate 6) ∧
    f ⟨1998, 12, 31⟩ .landesabgabe = none ∧ f ⟨1999, 1, 1⟩ .landesabgabe = some (.monate 12) := by
  decide

/-- § 31 Abs 2 und 3 VStG mit § 254 Abs 1 Z 1: Ist es für ein Straferkenntnis zu spät, wenn seit der Tat so viele volle Jahre vergangen sind? Zeiten, die nicht eingerechnet werden, sind vorher abzuziehen. `none` wie bei `verfolgungsfrist`. -/
def zuSpaetFuerErkenntnis (tag : Datum) (a : Tatart) (jahre : Nat) : Option Wertung :=
  if Datum.lt tag ⟨1999, 1, 1⟩ || decide (a = .finanzstrafbehoerdeZustaendig) then none
  else some <|
    if decide (3 ≤ jahre) then .ja
    else if decide (1 ≤ jahre) && imBereich a && !Datum.lt tag neueVerjaehrungSeit && !seit .bundesfinanzgericht2014 tag then .offen
    else .nein

/-- Drei Jahre; nur im zweiten Halbjahr 2013 kann bei Abgaben schon ein Jahr genügt haben. -/
theorem strafbarkeit_zweites_halbjahr_2013 :
    let z := fun (tag : Datum) (j : Nat) => zuSpaetFuerErkenntnis tag .landesabgabe j
    z ⟨2026, 12, 24⟩ 2 = some .nein ∧ z ⟨2026, 12, 24⟩ 3 = some .ja ∧ z ⟨2013, 6, 30⟩ 1 = some .nein ∧ z ⟨2013, 7, 1⟩ 0 = some .nein ∧ z ⟨2013, 7, 1⟩ 1 = some .offen ∧ z ⟨2013, 12, 31⟩ 2 = some .offen ∧ z ⟨2013, 12, 31⟩ 3 = some .ja ∧
    z ⟨2014, 1, 1⟩ 1 = some .nein ∧ zuSpaetFuerErkenntnis ⟨2013, 7, 1⟩ .fehlendeBewilligung 1 = some .nein ∧ zuSpaetFuerErkenntnis ⟨2013, 7, 1⟩ .kommunalsteuer 1 = some .offen ∧ zuSpaetFuerErkenntnis ⟨2013, 7, 1⟩ .kommunalsteuerUebrige 1 = some .offen ∧
    zuSpaetFuerErkenntnis ⟨2026, 12, 24⟩ .finanzstrafbehoerdeZustaendig 3 = none ∧ z ⟨1998, 12, 31⟩ 3 = none ∧ z ⟨1999, 1, 1⟩ 3 = some .ja := by
  decide

/-- Parkgebühr am Freitag, 13. März 2026 nicht bezahlt: Eine Strafverfügung noch am Montag, 15. März 2027 kommt rechtzeitig, weil der 13. März 2027 ein Samstag ist; am 16. März ist die Verfolgung verjährt. -/
theorem parkgebuehr_verjaehrung :
    let p := VStG.Verjaehrung.pruefe (some AVG.Fristen.kalender2026) { abgeschlossen := ⟨2026, 3, 13⟩ } 0
    p [(⟨2027, 3, 15⟩ : Datum).toTag] (⟨2027, 6, 1⟩ : Datum).toTag = .nichtVerjaehrt ∧ p [(⟨2027, 3, 16⟩ : Datum).toTag] (⟨2027, 6, 1⟩ : Datum).toTag = .verfolgungsverjaehrt := by
  decide +kernel

/-! ## Gemeinden bis Ende 2013 (§ 254 Abs 1) -/

/-- § 254 Abs 1 bis Ende 2013: Durften Organe der Gemeinde Sicherheitsleistung, Beschlagnahme und Organstrafverfügung (§§ 37, 39 und 50 VStG) wegen § 254 nicht anwenden? `some false` heißt nur, dass § 254 es nicht verbietet: weil die Sache nicht in seinen Bereich fällt, die Stadt ein eigenes Statut hat oder der Tag nach 2013 liegt. Ob das VStG die Maßnahme erlaubt, ist eine andere Frage. `none` vor 1999: nicht gerechnet. -/
def gemeindeGesperrt (tag : Datum) (a : Tatart) (stadtMitStatut : Bool) : Option Bool :=
  if Datum.lt tag ⟨1999, 1, 1⟩ then none else some (imBereich a && !stadtMitStatut && !seit .bundesfinanzgericht2014 tag)

/-- Grenztage 1. Jänner 1999 und 1. Jänner 2014. -/
theorem gemeinde_gesperrt_grenztag :
    gemeindeGesperrt ⟨2013, 12, 31⟩ .landesabgabe false = some true ∧ gemeindeGesperrt ⟨2013, 12, 31⟩ .landesabgabe true = some false ∧ gemeindeGesperrt ⟨2013, 12, 31⟩ .fehlendeBewilligung false = some false ∧ gemeindeGesperrt ⟨2014, 1, 1⟩ .landesabgabe false = some false ∧
    gemeindeGesperrt ⟨1999, 1, 1⟩ .landesabgabe false = some true ∧ gemeindeGesperrt ⟨1998, 12, 31⟩ .landesabgabe false = none := by
  decide

/-! ## Strafe bei der Kommunalsteuer (§ 15 KommStG) -/

/-- Taten nach § 15 KommStG. Abs 2 und 3 setzen voraus, dass Abs 1 nicht verwirklicht ist, und Vorsatz. -/
inductive KommunalsteuerTat where
  /-- Abs 1: Verkürzung, mit dem verkürzten Betrag in Cent. -/
  | verkuerzung (vorsaetzlich : Bool) (cent : Nat)
  /-- Abs 2: vorsätzlich „nicht spätestens am fünften Tag nach Fälligkeit entrichtet oder abführt“ und den Betrag bis dahin auch nicht bekanntgegeben. -/
  | nichtEntrichtet
  /-- Abs 3: vorsätzlich die Erklärung nicht rechtzeitig eingereicht oder die Pflicht zu Büchern und Aufzeichnungen verletzt. -/
  | ordnungswidrigkeit
  deriving DecidableEq, Repr

/-- § 15 Abs 1 bis 3 KommStG: höchste Geldstrafe in Cent. -/
def hoechststrafeCent : KommunalsteuerTat → Nat
  | .verkuerzung true c => min (2 * c) 5000000
  | .verkuerzung false c => min c 2500000
  | .nichtEntrichtet => 500000
  | .ordnungswidrigkeit => 50000

/-- 3000 Euro verkürzt: vorsätzlich bis 6000 Euro, fahrlässig bis 3000 Euro. Die Obergrenzen greifen ab 25 000 Euro. -/
theorem kommunalsteuer_strafe_beispiele :
    hoechststrafeCent (.verkuerzung true 300000) = 600000 ∧ hoechststrafeCent (.verkuerzung false 300000) = 300000 ∧ hoechststrafeCent (.verkuerzung true 2500000) = 5000000 ∧ hoechststrafeCent (.verkuerzung true 2500001) = 5000000 ∧
    hoechststrafeCent (.verkuerzung false 2500001) = 2500000 ∧ hoechststrafeCent (.verkuerzung false 2500000) = 2500000 ∧ hoechststrafeCent .nichtEntrichtet = 500000 ∧ hoechststrafeCent .ordnungswidrigkeit = 50000 := by
  decide

end AustrianLawLean.FinStrG.Landesabgaben
