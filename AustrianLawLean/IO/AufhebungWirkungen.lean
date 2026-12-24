import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Nach dem Insolvenzverfahren: Rechte des Schuldners und der Gläubiger (§§ 59 bis 62 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 59 (`NOR40236924`), § 60 (`NOR40236925`), § 61 (`NOR40118444`), § 62 (`NOR40236926`).

* **§ 59:** „Durch den rechtskräftigen Beschluss des Insolvenzgerichts“ über die Aufhebung „tritt der Schuldner wieder in das Recht, über sein Vermögen frei zu verfügen, soweit dieses Bundesgesetz nicht eine Einschränkung festlegt“.
* **§ 60 Abs 1:** Insolvenzgläubiger können „ihre unberichtigten Forderungen auf das zur freien Verfügung bleibende oder nach der Aufhebung des Insolvenzverfahrens erworbene Vermögen des Schuldners geltend machen“, „gleichviel ob sie ihre Forderungen im Insolvenzverfahren angemeldet haben oder nicht“. Nach einem Sanierungsplan „gilt dies auch für Massegläubiger“.
* **§ 60 Abs 2:** Hat der Schuldner eine Forderung „nicht ausdrücklich bestritten“, „bindet ihre Feststellung die Gerichte und, wenn besondere Gesetze nichts anderes bestimmen, auch die Verwaltungsbehörden“. Eine Klage bleibt zulässig, aber „dem unterlegenen Beklagten“ sind „die Prozeßkosten zu ersetzen, es sei denn, er hat die Abweisung des Klagebegehrens beantragt oder der Kläger benötigt das Urteil“ im Ausland.
* **§ 61:** Auch „auf Grund der Eintragung in das Anmeldungsverzeichnis“ kann „Exekution geführt werden“. Läuft schon eine Exekution aus einem anderen Titel für dieselbe Forderung, ist eine zweite „unzulässig“.
* **§ 62:** Die Folgen der „Aufhebung des Insolvenzverfahrens durch Sanierungsplan“ bleiben unberührt.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 59 1/17, § 60 7/16, § 61 2/33, § 62 0/0; VwGH: § 60 6/2, § 61 2/3; VfGH: § 60 0/2, § 61 0/0; je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet.

* **OGH RS0063964** (zur KO, zuletzt 2013): Die Exekutionssperre endet »erst mit Rechtskraft des Aufhebungsbeschlusses«.
* **OGH RS0064690** (zur KO, zuletzt 2018): Mit der Rechtskraft wird allein der ehemalige Gemeinschuldner Partei in einem Rechtsstreit, der gegen den Verwalter geführt wurde.
* **OGH RS0037218** (zur KO, zuletzt 2025): Ein durch die Eröffnung unterbrochener Prozess »wird durch die Konkursaufhebung nicht wieder aufgenommen«; es braucht einen Antrag.
* **OGH RS0063643** (zur KO, zuletzt 1987): Handlungen des Verwalters bleiben für den Schuldner bindend.
* **OGH RS0063803** (zur KO, zuletzt 2017): Handlungen des Schuldners, die nach § 3 unwirksam waren, sind ab der Aufhebung wirksam.
* **OGH RS0065354** (zuletzt 2026): Für bekanntes, nicht verwertetes Vermögen endet die Exekutionssperre mit der rechtskräftigen Aufhebung.
* **OGH RS0061896** (zur KO, zuletzt 1984): § 59 gilt nicht für eine Kommanditgesellschaft, weil sie durch die Eröffnung aufgelöst ist.
* **OGH RS0110274** (zur KO, zuletzt 2021): Für Masseforderungen haftet der Schuldner nachher »nur soweit unbeschränkt«, als sie aus einem Vertrag mit ihm stammen, an den der andere gebunden war; sonst teils nur mit dem Wert dessen, was er aus der Masse zurückbekommen hat.
* **VwGH Ra 2022/08/0005** (2024): Auch nach einem Zahlungsplan haftet der Schuldner den Massegläubigern nach § 60 Abs 1.
* **OGH RS0135253** (2024): Die Feststellung hat für spätere Leistungsklagen »Bindungswirkungen, die der materiellen Rechtskraft gleichkommen«.
* **OGH RS0041131** (zuletzt 2026): Eine zu hohe Ausschüttung kann nur nach einer Wiederaufnahme zurückgefordert werden.
* **OGH RS0064820** (zur KO, zuletzt 2003): Der Schuldner muss die Forderung schon in der Prüfungstagsatzung bestreiten.
* **OGH RS0108263** (zur KO, zuletzt 2017): Die Bestätigung der Vollstreckbarkeit gibt es »erst nach rechtskräftiger Aufhebung des Konkurses«; vorher ist auch in überlassenes Vermögen keine Exekution möglich.
* **OGH RS0001299** (zur KO, zuletzt 1992): Bei einer bedingten Forderung muss der Eintritt der Bedingung nachgewiesen sein.
* **OGH RS0000155** (zur KO, zuletzt 1981): Hat der Gläubiger den Titel nach § 61, ist der alte Titel »aufgezehrt«.
* **OGH RS0034245** (zur KO, zuletzt 2018): Die unbestrittene Eintragung verlängert die Verjährungsfrist.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP zu § 59: Beim Sanierungsplan, beim Zahlungsplan und bei der Einleitung des Abschöpfungsverfahrens ist seit der GIN 2006 ‚kein eigener Beschluss über die Aufhebung des Insolvenzverfahrens mehr erforderlich‘.

## Befunde

* **Ohne Plan bleibt der Rest der Schulden bestehen** (`io_rest_nach_aufhebung`), auch wenn die Forderung nie angemeldet war.
* **Schweigen des Schuldners in der Prüfungstagsatzung schafft einen Exekutionstitel** (`io_titel_aus_verzeichnis`).
* **Eine zusätzliche Klage kann den Gläubiger Kosten bringen, obwohl er gewinnt** (`io_kosten_trotz_sieg`).

## Auslegung

* **§ 60 Abs 1 Satz 2** nennt nur den Sanierungsplan. Für den Zahlungsplan folgt das Modell VwGH Ra 2022/08/0005. Für andere Aufhebungen gibt § 60 keine Regel für Massegläubiger: `nichtGeregelt`; dazu RS0110274.
* **Nach Sanierungsplan oder Zahlungsplan** gilt für Insolvenzgläubiger der Plan (§§ 62, 156, 193 ff), im Abschöpfungsverfahren sind Exekutionen einzelner Gläubiger unzulässig (§ 206 Abs 1). Das Ergebnis verweist darauf.
* **Exekution aus dem Anmeldungsverzeichnis** (§ 61): § 61 unterscheidet nicht, wie das Verfahren geendet hat. Das Ergebnis nennt deshalb den Umfang nach `zugriff`: nach einem Plan nur, was er vorsieht; im Abschöpfungsverfahren keine Exekution (§ 206 Abs 1, `NOR40236989`).
* **Tag der Rechtskraft:** Der Schuldner verfügt ab diesem Tag wieder frei.

## Zeitlicher Bereich

* § 59 gilt mit diesem Text für Verfahren ab 1. Juli 2010 (§ 273 Abs 1, `NOR40118062`); die Fassung davor (`NOR12023300`) stellte auf die Aufhebung des Konkurses ab. § 60 Abs 1 Satz 2 stand schon seit 1. März 2006 im Gesetz (`NOR40073771`). Die Funktionen fragen nicht nach dem Tag der Eröffnung; für ältere Verfahren ist die damalige Fassung zu lesen.

## Nicht modelliert

* Wirkungen des Sanierungsplans und Wiederaufleben (§§ 156, 156a), Nachtragsverteilung (§ 138), Rechnungen und Aufhebungsgründe (§§ 123 bis 123b, 139).
* Zinsen seit der Eröffnung: `IO.Insolvenzforderungen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 59, 60, 61, 62 IO (freie Verfügung nach der Aufhebung, Restforderungen, Bindung der Feststellung, Exekutionstitel), OGH RS0063964, RS0108263, VwGH Ra 2022/08/0005 | `io_wieder_frei_faelle`, `io_rest_nach_aufhebung`, `io_anmeldung_unerheblich`, `io_feststellung_bindet`, `io_kosten_trotz_sieg`, `io_titel_aus_verzeichnis`, `io_zweite_exekution`

namespace AustrianLawLean.IO.AufhebungWirkungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Der Schuldner (§ 59) -/

/-- Wie frei der Schuldner über sein Vermögen verfügt. -/
inductive Verfuegung where
  /-- Noch gar nicht, das Verfahren wirkt fort. -/
  | nochNicht
  /-- Ohne Einschränkung. -/
  | frei
  /-- Nur soweit das Gesetz es zulässt, etwa im Abschöpfungsverfahren oder bei Überwachung durch einen Treuhänder. -/
  | eingeschraenkt
  deriving DecidableEq, Repr

/-- § 59: Kann der Schuldner an diesem Tag wieder verfügen? Es zählt die Rechtskraft des Beschlusses über Sanierungsplan, Zahlungsplan, Abschöpfungsverfahren oder die sonstige Aufhebung (RS0063964). `einschraenkung`: Das Gesetz legt eine Einschränkung fest.
    * @key p59/t1 -/
def verfuegung (rechtskraft : Option Datum) (tag : Datum) (einschraenkung : Bool) : Verfuegung :=
  match rechtskraft with
  | none => .nochNicht
  | some r => if Datum.lt tag r then .nochNicht else if einschraenkung then .eingeschraenkt else .frei

/-- Rechtskraft am 15. März 2027. -/
theorem io_wieder_frei_faelle :
    let v := verfuegung (some ⟨2027, 3, 15⟩)
    v ⟨2027, 3, 14⟩ false = .nochNicht ∧ v ⟨2027, 3, 15⟩ false = .frei ∧ v ⟨2027, 3, 15⟩ true = .eingeschraenkt ∧ verfuegung none ⟨2027, 3, 15⟩ false = .nochNicht := by
  decide

/-! ## Offene Forderungen (§ 60 Abs 1, § 62) -/

/-- Wie das Verfahren geendet hat. -/
inductive Aufhebung where
  /-- Durch einen bestätigten Sanierungsplan. -/
  | sanierungsplan
  /-- Durch einen bestätigten Zahlungsplan. -/
  | zahlungsplan
  /-- Mit Einleitung des Abschöpfungsverfahrens. -/
  | abschoepfung
  /-- Sonst, etwa nach der Verteilung oder weil das Geld ausgegangen ist. -/
  | sonst
  deriving DecidableEq, Repr

/-- Wer noch etwas zu bekommen hat. -/
inductive Glaeubiger where
  /-- Ein Insolvenzgläubiger; ob er seine Forderung angemeldet hat. -/
  | insolvenz (angemeldet : Bool)
  /-- Ein Massegläubiger. -/
  | masse
  deriving DecidableEq, Repr

/-- Was er nach der Aufhebung verlangen kann. -/
inductive Zugriff where
  /-- Den ganzen Rest, aus freiem und neuem Vermögen. -/
  | ganzerRest
  /-- Nur, was der Plan vorsieht. -/
  | nurNachPlan
  /-- Keine eigene Exekution, solange das Abschöpfungsverfahren läuft. -/
  | gesperrt
  /-- § 60 sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 60 Abs 1 und § 62: Zugriff auf das Vermögen des Schuldners nach der Aufhebung.
    * @key p60/abs1/satz1
    * @key p60/abs1/satz2
    * @key p62/t1 -/
def zugriff : Aufhebung → Glaeubiger → Zugriff
  | .sonst, .insolvenz _ => .ganzerRest
  | .sanierungsplan, .insolvenz _ | .zahlungsplan, .insolvenz _ => .nurNachPlan
  | .abschoepfung, .insolvenz _ => .gesperrt
  | .sanierungsplan, .masse | .zahlungsplan, .masse => .ganzerRest
  | .abschoepfung, .masse | .sonst, .masse => .nichtGeregelt

/-- Alle Arten der Aufhebung. -/
theorem io_rest_nach_aufhebung :
    zugriff .sonst (.insolvenz true) = .ganzerRest ∧ zugriff .sanierungsplan (.insolvenz true) = .nurNachPlan ∧ zugriff .zahlungsplan (.insolvenz true) = .nurNachPlan ∧ zugriff .abschoepfung (.insolvenz true) = .gesperrt ∧
    zugriff .sanierungsplan .masse = .ganzerRest ∧ zugriff .zahlungsplan .masse = .ganzerRest ∧ zugriff .abschoepfung .masse = .nichtGeregelt ∧ zugriff .sonst .masse = .nichtGeregelt := by
  decide

/-- § 60 Abs 1: Wurde das Verfahren ohne Plan aufgehoben, ist gleichgültig, ob die Forderung angemeldet war.
    * @key p60/abs1/satz1 -/
theorem io_anmeldung_unerheblich : zugriff .sonst (.insolvenz true) = zugriff .sonst (.insolvenz false) ∧ zugriff .sonst (.insolvenz false) = .ganzerRest := by
  decide

/-! ## Bindung und Kosten (§ 60 Abs 2) -/

/-- Wer an die Feststellung gebunden sein soll. -/
inductive Stelle where
  /-- Ein Gericht. -/
  | gericht
  /-- Eine Verwaltungsbehörde; ob ein besonderes Gesetz etwas anderes bestimmt. -/
  | behoerde (andersBestimmt : Bool)
  deriving DecidableEq, Repr

/-- § 60 Abs 2 Satz 1: Bindet die Feststellung der Insolvenzforderung? `bestritten`: Der Schuldner hat sie ausdrücklich bestritten.
    * @key p60/abs2/satz1 -/
def bindung (festgestellt bestritten : Bool) (s : Stelle) : Ausgang :=
  if festgestellt && !bestritten && s != .behoerde true then .besteht else .nichtGeregelt

/-- Ein Gericht und eine Behörde, mit und ohne Bestreitung. -/
theorem io_feststellung_bindet :
    bindung true false .gericht = .besteht ∧ bindung true true .gericht = .nichtGeregelt ∧ bindung false false .gericht = .nichtGeregelt ∧ bindung true false (.behoerde false) = .besteht ∧ bindung true false (.behoerde true) = .nichtGeregelt := by
  decide

/-- § 60 Abs 2 Satz 2: Muss der Kläger, der trotz bindender Feststellung geklagt und gewonnen hat, dem Beklagten die Kosten ersetzen? `abweisungBeantragt`: Der Beklagte hat beantragt, die Klage abzuweisen. `fuerAusland`: Der Kläger braucht das Urteil für die Exekution in einem Staat, der den Auszug aus dem Anmeldungsverzeichnis nicht anerkennt.
    * @key p60/abs2/satz2 -/
def kostenersatzDesSiegers (bindend : Ausgang) (abweisungBeantragt fuerAusland : Bool) : Ausgang :=
  if bindend = .besteht && !abweisungBeantragt && !fuerAusland then .besteht else .nichtGeregelt

/-- Der Beklagte hat sich nicht gewehrt: Der Kläger zahlt. -/
theorem io_kosten_trotz_sieg :
    kostenersatzDesSiegers (bindung true false .gericht) false false = .besteht ∧ kostenersatzDesSiegers (bindung true false .gericht) true false = .nichtGeregelt ∧ kostenersatzDesSiegers (bindung true false .gericht) false true = .nichtGeregelt ∧ kostenersatzDesSiegers (bindung true true .gericht) false false = .nichtGeregelt := by
  decide

/-! ## Exekution aus dem Anmeldungsverzeichnis (§ 61) -/

/-- Ergebnis zur Exekution aus dem Anmeldungsverzeichnis. -/
inductive Verzeichnistitel where
  /-- Exekution ist möglich, im angegebenen Umfang. -/
  | exekution (umfang : Zugriff)
  /-- Derzeit nicht zulässig. -/
  | unzulaessig
  /-- § 61 gibt keinen Titel. -/
  | nichtGeregelt
  /-- Es ist noch nicht geklärt, ob die Bedingung eingetreten ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 61 Satz 1: Kann ein Insolvenzgläubiger auf Grund der Eintragung in das Anmeldungsverzeichnis Exekution führen, und in welchem Umfang? `aufhebung`: wie das Verfahren rechtskräftig geendet hat; `none`, solange es das nicht hat (RS0108263). Bei `abschoepfung` läuft das Abschöpfungsverfahren noch. `bedingungErfuellt`: `ja`, wenn die Forderung unbedingt ist oder der Eintritt der Bedingung nachgewiesen wird (RS0001299).
    * @key p61/t1/satz1 -/
def exekutionAusVerzeichnis (aufhebung : Option Aufhebung) (festgestellt bestritten : Bool) (bedingungErfuellt : Wertung) : Verzeichnistitel :=
  match aufhebung with
  | none | some .abschoepfung => .unzulaessig
  | some a =>
    if !festgestellt || bestritten then .nichtGeregelt
    else match bedingungErfuellt with | .ja => .exekution (zugriff a (.insolvenz true)) | .nein => .nichtGeregelt | .offen => .offen

/-- Mit jeder fehlenden Voraussetzung und jeder Art der Aufhebung. -/
theorem io_titel_aus_verzeichnis :
    let e := exekutionAusVerzeichnis
    e (some .sonst) true false .ja = .exekution .ganzerRest ∧ e (some .sanierungsplan) true false .ja = .exekution .nurNachPlan ∧ e (some .zahlungsplan) true false .ja = .exekution .nurNachPlan ∧ e (some .abschoepfung) true false .ja = .unzulaessig ∧ e none true false .ja = .unzulaessig ∧
    e (some .sonst) true true .ja = .nichtGeregelt ∧ e (some .sonst) false false .ja = .nichtGeregelt ∧ e (some .sonst) true false .nein = .nichtGeregelt ∧ e (some .sonst) true false .offen = .offen := by
  decide

/-- § 61 Satz 2: Darf für dieselbe Forderung eine Exekution aus einem zweiten Titel bewilligt werden? Nicht, solange das Exekutionsverfahren aus dem ersten läuft; eine trotzdem bewilligte ist einzustellen.
    * @key p61/t1/satz2 -/
def zweiteExekution (ersteLaeuft : Bool) : Ausgang := if ersteLaeuft then .ausgeschlossen else .nichtGeregelt

/-- Während und nach der ersten Exekution. -/
theorem io_zweite_exekution : zweiteExekution true = .ausgeschlossen ∧ zweiteExekution false = .nichtGeregelt := by
  decide

end AustrianLawLean.IO.AufhebungWirkungen
