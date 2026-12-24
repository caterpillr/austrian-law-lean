import AustrianLawLean.ABGB.VerjaehrungHemmung
import AustrianLawLean.EO.Anfechtungsfolgen447
import AustrianLawLean.IO.WirkungEroeffnung

/-!
# Prozesse und Verjährung im Insolvenzverfahren (§§ 6 bis 9 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 6 (`NOR40236877`), § 7 (`NOR40236878`), § 8 (`NOR40236879`), § 8a (`NOR40073763`), § 9 (`NOR40236880`).

* **§ 6 Abs 1:** Prozesse um das Massevermögen können „gegen den Schuldner weder anhängig noch fortgesetzt werden“.
* **§ 6 Abs 2:** Prozesse über Ab- und Aussonderung sind möglich, „jedoch nur gegen den Insolvenzverwalter“.
* **§ 6 Abs 3:** Prozesse, die das Massevermögen „überhaupt nicht betreffen“, führt der Schuldner weiter.
* **§ 7 Abs 1:** Alle anderen anhängigen Prozesse „werden durch die Eröffnung des Insolvenzverfahrens unterbrochen“, für Streitgenossen nur bei einheitlicher Streitpartei.
* **§ 7 Abs 2 und 3:** Aufnehmen können sie „vom Insolvenzverwalter, von den Streitgenossen des Schuldners und vom Gegner“; bei anzumeldenden Forderungen nicht „vor Abschluß der Prüfungstagsatzung“, danach auch Gläubiger, „die die Forderung bei der Prüfungstagsatzung bestritten haben“.
* **§ 8:** Lehnt der Verwalter den Eintritt ab, „so scheiden der Anspruch oder die vom Aussonderungskläger beanspruchten Sachen aus der Insolvenzmasse aus“. Schweigen bis zum Ende der gerichtlichen Frist gilt als Ablehnung. Dann können Schuldner, Streitgenossen und Gegner das Verfahren aufnehmen.
* **§ 8a:** Das alles gilt „sinngemäß für Außerstreitverfahren“.
* **§ 9:** „Durch die Anmeldung im Insolvenzverfahren wird die Verjährung der angemeldeten Forderung unterbrochen.“ Sie beginnt neu „mit dem Ablauf des Tages, an dem der Beschluß über die Aufhebung des Insolvenzverfahrens rechtskräftig geworden ist“. Bei Bestreitung gilt sie „vom Tage der Anmeldung bis zum Ablauf der für die Geltendmachung des Anspruches bestimmten Frist als gehemmt“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 6 15/105, § 7 18/139, § 8 3/16, § 8a 5/nicht abgefragt, § 9 1/14; VwGH: § 6 19/93, § 7 12/48; VfGH: § 6 4/2, § 7 0/4; je Norm sind höchstens die 20 bis 25 jüngsten Rechtssätze gelesen. Bis 30. Juni 2010 hieß das Gesetz Konkursordnung (KO).

* **OGH RS0064115** (zur KO, zuletzt 2025): Den Schuldnerprozess gibt es, wenn der Gegenstand »gar nicht vermögensrechtlicher Natur ist« oder »weder einen Aktivbestandteil noch einen Passivbestandteil« der Masse bildet; ist er mit solchen Ansprüchen »derart eng verknüpft«, dass sich das Urteil auf sie auswirkt, zählt er nicht dazu. **RS0135242** (zur IO): »Statusprozesse sind nicht von § 7 IO erfasst.« **RS0063824** (zur KO): Laufender gesetzlicher Unterhalt kann gegen den Schuldner eingeklagt werden.
* **OGH RS0041970** (zur KO): Führt der Schuldner allein einen Prozess um einen Masseanspruch, ist das Verfahren »nichtig«. **RS0064107** (zur KO): Im Schuldnerprozess »findet keine Vertretung des Gemeinschuldners durch den Masseverwalter statt«.
* **OGH RS0037047** (zur KO, zuletzt 2025): Unterbrochen werden »auch solche über Absonderungsansprüche nach § 6 Abs 2 KO«. **RS0064071** (zur KO): Umfasst ein Prozess auch Ansprüche, die nicht anzumelden sind, kann er wegen dieser früher aufgenommen werden (»Teilfortsetzung«).
* **OGH RS0037218** (zur KO): Der Prozess »wird durch die Konkursaufhebung nicht wieder aufgenommen«; es braucht einen Antrag. **RS0133903** (zur IO): Die Unterbrechung tritt auch beim »Sanierungsverfahrens mit Eigenverwaltung« ein.
* **OGH RS0113288** (zur KO): § 8 Abs 1 meint »Aktivprozesse ohne Rücksicht darauf, wer Kläger ist«. **RS0113290** (zur KO): »In Passivprozessen« kann der Verwalter den Eintritt nicht verweigern. **RS0064110** (zur KO): § 8 gilt nur für Prozesse, die bei der Eröffnung »bereits anhängig waren«. **RS0064061** (zur KO, zuletzt 2023): Gegen den Schuldner geht es »erst dann« weiter, wenn der Verwalter ablehnt; die Ablehnung kann »in jeder Form erklärt werden«.
* **OGH RS0143710** (zur IO): Beim Nachlass werden nur »massebezogenen Teilen des Verlassenschaftsverfahrens« unterbrochen. **RS0130016** (zur IO): »Ein die Masse betreffendes Schiedsverfahren wird durch die Insolvenzeröffnung unterbrochen.«
* **OGH RS0108885** (zur KO, zuletzt 2019): § 9 Abs 2 ist »eine Ablaufshemmung« und gilt analog für »Präklusivfristen«. Der Text von 9 ObA 178/97k lehnt eine »Fortlaufshemmung« ausdrücklich ab. **RS0064013** (zur KO): Nur die Anmeldung »unterbricht die Verjährung«. **RS0064118** (zur KO, 1939): Eine Anmeldung als Masseforderung ersetzt sie nicht.
* **VwGH 2013/07/0174** (zur IO): »Verwaltungsverfahren sind keine Rechtsstreitigkeiten iSd § 6 IO.« **VwGH 2009/08/0122** (zur KO): Auch das verwaltungsgerichtliche Verfahren wird nicht unterbrochen. Ist die Masse betroffen, vertritt der Verwalter den Schuldner dort (VwGH 2012/10/0002).

## Befunde

* **Die Eröffnung allein stoppt die Verjährung nicht** (`io_verjaehrung_faelle`): Wer klagen wollte und nicht mehr darf, muss vor dem Ende der Frist anmelden.
* **Bestrittene Forderung** (`io_verjaehrung_faelle`): Es bleibt nur Zeit, bis zum Ende der Klagefrist zu klagen. Die Zeit des Verfahrens wird nicht angehängt.
* **Schweigen des Verwalters** (`io_schweigen_ist_ablehnung`): Der Tag nach der Frist gibt den Anspruch an den Schuldner zurück. Ohne gerichtliche Frist geschieht das nicht.

## Auslegung

* **Neue Verjährungsfrist** (§ 9 Abs 1): Wie lang die neu beginnende Frist ist, sagt § 9 nicht; sie ist Eingabe (`jahre`). Eine festgestellte Forderung kann in dreißig Jahren verjähren (Judikatschuld, `ABGB.VerjaehrungHemmung.judikatEnde`); das ist hier nicht entschieden.
* **Bestritten und trotzdem unterbrochen?** Abs 1 knüpft nur an die Anmeldung an, Abs 2 spricht bei Bestreitung von Hemmung. Das Modell liest Abs 2 als besondere Regel. 9 ObA 178/97k sagt das nicht ausdrücklich, nur dass Abs 2 eine Ablaufhemmung ist; der Vorrang ist eine Folgerung daraus, dass Abs 2 sonst leer wäre.
* **Verwalter nach der Ablehnung** (§ 8 Abs 3): Der Text nennt ihn nicht mehr unter denen, die aufnehmen können: `nichtGeregelt`. Einen Widerruf der Ablehnung hält RS0113290 (zur KO) für unzulässig.

## Zeitlicher Bereich

* Verfahren, die nach dem 30. Juni 2010 eröffnet wurden. §§ 6 bis 9 KO lauteten davor inhaltlich gleich; § 8a gilt für Verfahren, die nach dem 28. Februar 2006 eröffnet wurden.

## Nicht modelliert

* Prozesse um Masseforderungen (§§ 46, 124) und der Prüfungsprozess (§§ 110 bis 113), Heilung einer Klage gegen den Schuldner durch Bestreitung (RS0119602 zur KO).
* Wie die Aufnahme beantragt wird (§§ 164 ff ZPO, `ZPO.UnterbrechungWirkung163`).
* Prozesse des Sanierungsschuldners mit Eigenverwaltung (§ 173). Anfechtungsprozesse der Gläubiger (§ 37, `EO.Anfechtungsfolgen447`).
* Verjährung gegenüber Bürgen und Mitschuldnern (RS0032209 zur KO).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 8, 8a, 9 IO (Prozesse, Unterbrechung, Aufnahme, Verjährung) | `io_prozesssperre_faelle`, `io_unterbrechung_faelle`, `io_aufnahme_faelle`, `io_schweigen_ist_ablehnung`, `io_verfahrensarten`, `io_verjaehrung_faelle`

namespace AustrianLawLean.IO.RechtsstreitVerjaehrung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Welche Rechtsstreitigkeiten (§ 6) -/

/-- Worum es in dem Rechtsstreit geht. -/
inductive Streit where
  /-- Eine Forderung gegen den Schuldner, die im Insolvenzverfahren anzumelden ist (§ 6 Abs 1). -/
  | anmeldeforderung
  /-- Ein Absonderungsanspruch, etwa die Pfandrechtsklage (§ 6 Abs 2). -/
  | absonderung
  /-- Herausgabe einer Sache, die nicht zur Masse gehört (§ 6 Abs 2). -/
  | aussonderung
  /-- Ein Streit über einen Anspruch, der zur Masse gehört (§ 8 Abs 1 „in dem der Schuldner Kläger ist“). Auf die Parteirolle kommt es nicht an (RS0113288): Auch die Klage auf Feststellung, der Anspruch des Schuldners sei erloschen, gehört hierher (RS0113289). -/
  | aktivprozess
  /-- Ein Anspruch, der das Massevermögen „überhaupt nicht“ betrifft (§ 6 Abs 3), etwa eine Scheidung oder laufender gesetzlicher Unterhalt (RS0063824). -/
  | schuldnerprozess
  deriving DecidableEq, Repr

/-- § 6 Abs 3 (OGH RS0064115): Betrifft der Streit die Masse überhaupt nicht? Ja, wenn er gar nicht vermögensrechtlich ist, oder wenn er weder Aktiva noch Passiva der Masse bildet und auch nicht so eng mit solchen Ansprüchen verknüpft ist, dass sich das Urteil zwingend auf sie auswirkt.
    * @key p6/abs3 -/
def istSchuldnerprozess (vermoegensrechtlich bestandteilDerMasse engVerknuepft : Wertung) : Wertung :=
  vermoegensrechtlich.nicht.oder (bestandteilDerMasse.nicht.und engVerknuepft.nicht)

/-- § 6 Abs 1 bis 3: Kann der Streit nach der Eröffnung vom Schuldner oder gegen ihn anhängig gemacht oder fortgesetzt werden? Den Aktivprozess nennt § 6 nicht; das vom Schuldner allein geführte Verfahren über einen Masseanspruch ist nichtig (RS0041970).
    * @key p6/abs1-3 -/
def mitSchuldner : Streit → Ausgang
  | .schuldnerprozess => .besteht
  | _ => .ausgeschlossen

/-- § 6: Kann der Streit nach der Eröffnung gegen den Insolvenzverwalter anhängig gemacht werden? Die Anmeldeforderung ist anzumelden; eine Klage kommt erst nach der Bestreitung (§ 110, hier `nichtGeregelt`). Den Schuldnerprozess führt der Verwalter nicht (RS0064107).
    * @key p6/abs2 -/
def gegenVerwalter : Streit → Ausgang
  | .absonderung | .aussonderung => .besteht
  | .schuldnerprozess => .ausgeschlossen
  | .anmeldeforderung | .aktivprozess => .nichtGeregelt

/-- Wer nach der Eröffnung Partei sein kann, und die Abgrenzung des Schuldnerprozesses. -/
theorem io_prozesssperre_faelle :
    mitSchuldner .anmeldeforderung = .ausgeschlossen ∧ mitSchuldner .absonderung = .ausgeschlossen ∧ mitSchuldner .aussonderung = .ausgeschlossen ∧ mitSchuldner .aktivprozess = .ausgeschlossen ∧ mitSchuldner .schuldnerprozess = .besteht ∧
    gegenVerwalter .absonderung = .besteht ∧ gegenVerwalter .aussonderung = .besteht ∧ gegenVerwalter .anmeldeforderung = .nichtGeregelt ∧ gegenVerwalter .aktivprozess = .nichtGeregelt ∧ gegenVerwalter .schuldnerprozess = .ausgeschlossen ∧
    istSchuldnerprozess .nein .offen .offen = .ja ∧ istSchuldnerprozess .ja .nein .nein = .ja ∧ istSchuldnerprozess .ja .ja .nein = .nein ∧ istSchuldnerprozess .ja .nein .ja = .nein ∧ istSchuldnerprozess .ja .nein .offen = .offen := by
  decide

/-! ## Unterbrechung und Aufnahme (§§ 7 und 8) -/

/-- § 7 Abs 1 Satz 1: Wird der bei der Eröffnung anhängige Streit unterbrochen? Alle außer dem Schuldnerprozess, auch jener über Aus- und Absonderung (RS0037047).
    * @key p7/abs1/satz1 -/
def unterbrochen (s : Streit) : Bool := s ≠ .schuldnerprozess

/-- § 7 Abs 1 Satz 2: Wirkt die Unterbrechung auch für einen Streitgenossen des Schuldners? „nur dann, wenn sie mit dem Schuldner eine einheitliche Streitpartei bilden“ (§ 14 ZPO).
    * @key p7/abs1/satz2 -/
def unterbrochenFuerStreitgenossen (s : Streit) (einheitlicheStreitpartei : Wertung) : Wertung := (ofBool (unterbrochen s)).und einheitlicheStreitpartei

/-- Wer das unterbrochene Verfahren aufnehmen will. -/
inductive Person where
  /-- Der Insolvenzverwalter. -/
  | verwalter
  /-- Ein Streitgenosse des Schuldners. -/
  | streitgenosse
  /-- Der Gegner. -/
  | gegner
  /-- Ein Insolvenzgläubiger, der die Forderung in der Prüfungstagsatzung bestritten hat. -/
  | bestreitenderGlaeubiger
  /-- Der Schuldner. -/
  | schuldner
  deriving DecidableEq, Repr

/-- Der Stand, auf den es für die Aufnahme ankommt. -/
structure Stand where
  /-- Die Prüfungstagsatzung ist abgeschlossen (§ 7 Abs 3). -/
  pruefungAbgeschlossen : Bool
  /-- Der Verwalter hat den Eintritt abgelehnt, auch durch Schweigen (§ 8 Abs 1 und 2). -/
  abgelehnt : Bool
  /-- Die Anmeldeforderung wurde in der Prüfungstagsatzung vom Verwalter oder von einem Insolvenzgläubiger bestritten; `offen`: nicht bekannt. -/
  bestritten : Wertung
  deriving DecidableEq, Repr

/-- § 8 Abs 1: Die Streitigkeiten, in denen eine Ablehnung des Eintritts das Recht aus der Masse ausscheiden lässt. -/
def ablehnbar : Streit → Bool
  | .aktivprozess | .aussonderung => true
  | _ => false

/-- § 8 Abs 2: Hat der Verwalter abgelehnt? Schweigt er, ab dem Tag nach dem Ende der Frist, die das Prozessgericht bestimmt hat; ohne bestimmte Frist nicht (`EO.Anfechtungsfolgen447.stand452`).
    * @key p8/abs2 -/
def hatAbgelehnt (heute : ZPO.UebergangRegel.KalenderTag) (e : EO.Anfechtungsfolgen447.Erklaerung452) : Bool := EO.Anfechtungsfolgen447.stand452 heute e = .abgelehnt

/-- § 8 Abs 1: Scheidet der Anspruch oder die Sache aus der Masse aus? Für die Anmeldeforderung und den Absonderungsanspruch sagt § 8 nichts; dort kann der Verwalter den Eintritt nicht verweigern (RS0113290). Geht es um einen beiderseits nicht erfüllten Vertrag, bedeutet die Ablehnung den Rücktritt (RS0064114); das bildet das Modell nicht ab.
    * @key p8/abs1 -/
def scheidetAus (s : Streit) (abgelehnt : Bool) : Ausgang := if ablehnbar s && abgelehnt then .besteht else .nichtGeregelt

/-- §§ 7 Abs 2 und 3, 8 Abs 3: Kann die Person das Verfahren aufnehmen? Bei Anmeldeforderungen vor dem Abschluss der Prüfungstagsatzung niemand; danach, wenn die Forderung bestritten ist. Ist sie nicht bestritten, sagt § 7 Abs 3 nichts (`nichtGeregelt`); nach RS0064071 wird das Verfahren bei Anerkennung durch den Verwalter nicht fortgesetzt. Der Schuldner nur nach einer Ablehnung (RS0064061). Hat der Verwalter abgelehnt, nennt § 8 Abs 3 ihn nicht mehr (`nichtGeregelt`).
    * @key p7/abs2
    * @key p7/abs3
    * @key p8/abs3 -/
def aufnahme (s : Streit) (t : Stand) (p : Person) : Ausgang :=
  if !unterbrochen s then .nichtGeregelt
  else if s = .anmeldeforderung && !t.pruefungAbgeschlossen then .ausgeschlossen
  else
    let mitBestreitung : Ausgang := if s = .anmeldeforderung then (match t.bestritten with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen) else .besteht
    match p with
    | .streitgenosse | .gegner => mitBestreitung
    | .verwalter => if ablehnbar s && t.abgelehnt then .nichtGeregelt else mitBestreitung
    | .bestreitenderGlaeubiger => if s = .anmeldeforderung then .besteht else .nichtGeregelt
    | .schuldner => if ablehnbar s then (if t.abgelehnt then .besteht else .ausgeschlossen) else .nichtGeregelt

/-- Unterbrechung: jeder Streit um die Masse, nicht der Schuldnerprozess; für Streitgenossen nur bei einheitlicher Streitpartei. -/
theorem io_unterbrechung_faelle :
    unterbrochen .anmeldeforderung = true ∧ unterbrochen .absonderung = true ∧ unterbrochen .aussonderung = true ∧ unterbrochen .aktivprozess = true ∧ unterbrochen .schuldnerprozess = false ∧
    unterbrochenFuerStreitgenossen .anmeldeforderung .ja = .ja ∧ unterbrochenFuerStreitgenossen .anmeldeforderung .nein = .nein ∧ unterbrochenFuerStreitgenossen .aktivprozess .offen = .offen ∧ unterbrochenFuerStreitgenossen .schuldnerprozess .ja = .nein := by
  decide

/-- Aufnahme: Anmeldeforderung vor und nach der Prüfungstagsatzung, bestritten, nicht bestritten und unbekannt; Aktivprozess vor und nach der Ablehnung durch den Verwalter. -/
theorem io_aufnahme_faelle :
    let vor : Stand := ⟨false, false, .offen⟩
    let nach : Stand := ⟨true, false, .ja⟩
    let abl : Stand := ⟨false, true, .offen⟩
    aufnahme .anmeldeforderung ⟨true, false, .nein⟩ .gegner = .nichtGeregelt ∧ aufnahme .anmeldeforderung ⟨true, false, .offen⟩ .gegner = .offen ∧ aufnahme .anmeldeforderung ⟨true, false, .nein⟩ .verwalter = .nichtGeregelt ∧ aufnahme .anmeldeforderung ⟨true, false, .offen⟩ .verwalter = .offen ∧ aufnahme .anmeldeforderung nach .streitgenosse = .besteht ∧ aufnahme .absonderung ⟨true, false, .nein⟩ .gegner = .besteht ∧
    aufnahme .anmeldeforderung vor .gegner = .ausgeschlossen ∧ aufnahme .anmeldeforderung vor .verwalter = .ausgeschlossen ∧ aufnahme .anmeldeforderung nach .gegner = .besteht ∧ aufnahme .anmeldeforderung nach .bestreitenderGlaeubiger = .besteht ∧ aufnahme .anmeldeforderung nach .verwalter = .besteht ∧ aufnahme .anmeldeforderung nach .schuldner = .nichtGeregelt ∧
    aufnahme .absonderung vor .gegner = .besteht ∧ aufnahme .absonderung vor .bestreitenderGlaeubiger = .nichtGeregelt ∧ aufnahme .absonderung abl .verwalter = .besteht ∧ aufnahme .absonderung abl .schuldner = .nichtGeregelt ∧
    aufnahme .aktivprozess vor .schuldner = .ausgeschlossen ∧ aufnahme .aktivprozess abl .schuldner = .besteht ∧ aufnahme .aussonderung abl .schuldner = .besteht ∧ aufnahme .aktivprozess abl .gegner = .besteht ∧ aufnahme .aktivprozess vor .verwalter = .besteht ∧ aufnahme .aktivprozess abl .verwalter = .nichtGeregelt ∧ aufnahme .aktivprozess vor .streitgenosse = .besteht ∧ aufnahme .schuldnerprozess nach .gegner = .nichtGeregelt := by
  decide

open EO.Anfechtungsfolgen447 (Erklaerung452) in
open ZPO.UebergangRegel (kt) in
/-- Das Gericht setzt eine Frist bis 15. Jänner 2027. Schweigt der Verwalter, gilt ab dem 16. Jänner die Ablehnung, und der Anspruch gehört wieder dem Schuldner. -/
theorem io_schweigen_ist_ablehnung :
    hatAbgelehnt (kt 2027 1 15) (.keine (some (kt 2027 1 15))) = false ∧ hatAbgelehnt (kt 2027 1 16) (.keine (some (kt 2027 1 15))) = true ∧ hatAbgelehnt (kt 2027 1 16) (.keine none) = false ∧ hatAbgelehnt (kt 2027 1 4) .ablehnung = true ∧ hatAbgelehnt (kt 2027 1 16) .eintritt = false ∧
    scheidetAus .aktivprozess true = .besteht ∧ scheidetAus .aussonderung true = .besteht ∧ scheidetAus .aktivprozess false = .nichtGeregelt ∧ scheidetAus .absonderung true = .nichtGeregelt ∧ scheidetAus .anmeldeforderung true = .nichtGeregelt := by
  decide

/-! ## Andere Verfahren (§ 8a) -/

/-- Die Art des Verfahrens. -/
inductive Verfahren where
  /-- Zivilprozess. -/
  | rechtsstreit
  /-- Außerstreitverfahren, etwa die Aufteilung nach der Scheidung. -/
  | ausserstreit
  /-- Schiedsverfahren. -/
  | schiedsverfahren
  /-- Verfahren vor einer Verwaltungsbehörde. -/
  | verwaltungsverfahren
  deriving DecidableEq, Repr

/-- Gelten die Regeln der §§ 6 bis 8? Für Außerstreitverfahren sinngemäß (§ 8a, seit 1. März 2006), für Schiedsverfahren nach OGH RS0130016. Verwaltungsverfahren sind keine Rechtsstreitigkeiten nach § 6 (VwGH 2013/07/0174), sie laufen weiter.
    * @key p8a/t1 -/
def gilt6bis8 : Verfahren → Ausgang
  | .rechtsstreit | .ausserstreit | .schiedsverfahren => .besteht
  | .verwaltungsverfahren => .ausgeschlossen

/-- Für welche Verfahren §§ 6 bis 8 gelten. -/
theorem io_verfahrensarten : gilt6bis8 .rechtsstreit = .besteht ∧ gilt6bis8 .ausserstreit = .besteht ∧ gilt6bis8 .schiedsverfahren = .besteht ∧ gilt6bis8 .verwaltungsverfahren = .ausgeschlossen := by
  decide

/-! ## Verjährung (§ 9) -/

/-- Was mit der Forderung im Insolvenzverfahren geschah. -/
inductive Anmeldung where
  /-- Nicht angemeldet. -/
  | keine
  /-- Angemeldet am Tag und nicht bestritten; rechtskräftig aufgehoben am zweiten Tag (`none`: Verfahren läuft noch). -/
  | unbestritten (am : Datum) (aufhebungRechtskraeftig : Option Datum)
  /-- Angemeldet am Tag und bei der Prüfungstagsatzung bestritten; letzter Tag der Frist für die Klage (§ 110 Abs 4). `geklagt`: Vor dem Ende der gehemmten Verjährung wurde geklagt oder der unterbrochene Prozess aufgenommen. -/
  | bestritten (am klagefristEnde : Datum) (geklagt : Wertung)

/-- Wie es um die Verjährung gegenüber dem Schuldner steht. -/
inductive Verjaehrung where
  /-- Sie läuft an diesem Tag ab. -/
  | endetAm (tag : Datum)
  /-- Sie ist unterbrochen und beginnt erst nach der Aufhebung neu. -/
  | unterbrochen
  /-- Es wurde rechtzeitig geklagt; ob und wie lange das die Verjährung unterbricht, richtet sich nach § 1497 ABGB und nicht nach § 9. -/
  | nachKlage
  /-- Nicht bekannt, ob geklagt wurde: Ohne Klage läuft sie an diesem Tag ab. -/
  | ohneKlageAm (tag : Datum)
  deriving DecidableEq, Repr

/-- § 9: Ende der Verjährung gegenüber dem Schuldner. `ende`: der letzte Tag ohne Insolvenzverfahren; `jahre`: die Dauer der Frist, die neu beginnt.
    Unbestritten (Abs 1): Mit der Anmeldung unterbrochen, Neubeginn mit dem Ablauf des Tages, an dem der Aufhebungsbeschluss rechtskräftig wurde. Bestritten (Abs 2), solange nicht geklagt wird: gehemmt bis zum Ablauf der Klagefrist. Das ist eine Ablaufhemmung (RS0108885): Die Frist endet nicht vor der Klagefrist, sie wird aber nicht um die Zwischenzeit verlängert. Eine Anmeldung nach dem Ende hilft nicht mehr.
    * @key p9/abs1
    * @key p9/abs2 -/
def verjaehrung (ende : Datum) (jahre : Nat) : Anmeldung → Verjaehrung
  | .keine => .endetAm ende
  | .unbestritten am aufhebung =>
    if Datum.lt ende am then .endetAm ende
    else match aufhebung with
      | none => .unterbrochen
      | some r => .endetAm (Datum.ofTag (ABGB.Verjaehrung.endeNach jahre r))
  | .bestritten am klagefrist geklagt =>
    if Datum.lt ende am then .endetAm ende
    else
      let gehemmtBis := if Datum.le klagefrist ende then ende else klagefrist
      match geklagt with
      | .ja => .nachKlage
      | .nein => .endetAm gehemmtBis
      | .offen => .ohneKlageAm gehemmtBis

/-- Die Forderung verjährt am 10. März 2027 (dreijährige Frist). Anmeldung am 10. März hilft noch, am 11. nicht mehr. Aufhebung rechtskräftig am 20. September 2027: Die drei Jahre beginnen neu. Bestritten mit Klagefrist bis 30. Juni 2027: Bis dahin ist Zeit zu klagen, nicht länger; endet die Klagefrist früher, bleibt es beim 10. März. -/
theorem io_verjaehrung_faelle :
    let v := verjaehrung ⟨2027, 3, 10⟩ 3
    v .keine = .endetAm ⟨2027, 3, 10⟩ ∧ v (.unbestritten ⟨2027, 3, 10⟩ none) = .unterbrochen ∧ v (.unbestritten ⟨2027, 3, 11⟩ none) = .endetAm ⟨2027, 3, 10⟩ ∧ v (.unbestritten ⟨2027, 1, 11⟩ (some ⟨2027, 9, 20⟩)) = .endetAm ⟨2030, 9, 20⟩ ∧
    v (.bestritten ⟨2027, 1, 11⟩ ⟨2027, 6, 30⟩ .nein) = .endetAm ⟨2027, 6, 30⟩ ∧ v (.bestritten ⟨2027, 1, 11⟩ ⟨2027, 3, 1⟩ .nein) = .endetAm ⟨2027, 3, 10⟩ ∧ v (.bestritten ⟨2027, 3, 10⟩ ⟨2027, 6, 30⟩ .nein) = .endetAm ⟨2027, 6, 30⟩ ∧ v (.bestritten ⟨2027, 3, 11⟩ ⟨2027, 6, 30⟩ .nein) = .endetAm ⟨2027, 3, 10⟩ ∧
    v (.bestritten ⟨2027, 1, 11⟩ ⟨2027, 6, 30⟩ .ja) = .nachKlage ∧ v (.bestritten ⟨2027, 1, 11⟩ ⟨2027, 6, 30⟩ .offen) = .ohneKlageAm ⟨2027, 6, 30⟩ ∧ v (.bestritten ⟨2027, 3, 11⟩ ⟨2027, 6, 30⟩ .ja) = .endetAm ⟨2027, 3, 10⟩ := by
  decide +kernel

end AustrianLawLean.IO.RechtsstreitVerjaehrung
