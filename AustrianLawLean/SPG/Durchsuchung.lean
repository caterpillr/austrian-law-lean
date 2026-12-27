import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.StPO.Durchsuchung

/-!
# Darf die Polizei in die Wohnung und mich durchsuchen? (§§ 39, 40, 41 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 39 (`NOR40093229`) in Kraft ab 1. Jänner 2008, § 40 (`NOR12063342`) in Kraft ab 1. Mai 1993,
§ 41 (`NOR40263018`) in Kraft ab 23. Juli 2024.

* **Betreten:** Die Polizei darf in eine Wohnung oder ein Auto, wenn das nötig ist, um erste Hilfe zu leisten oder einen gefährlichen Angriff abzuwehren. Einen Gerichtsbeschluss braucht sie dafür nicht.
* **Durchsuchen** ist mehr als betreten. Es geht nur bei der Suche nach einem gefährdeten Menschen, einem Angreifer oder einer Sache für einen Angriff.
* **Menschen durchsuchen:** Festgenommene immer, andere nur bei einem Zusammenhang mit einem gefährlichen Angriff und einem gefährlichen Gegenstand.
* **Großveranstaltung:** Hat die Behörde es angeordnet, kommt nur hinein, wer sich durchsuchen lässt.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 39 bis 41 SPG.

* **VfGH B1128/02 ua** (Dokumentnummer `JFR_09968991_02B01128_01`): Behauptet jemand, nur wegen der Hautfarbe durchsucht worden zu sein, muss sich das Gericht damit auseinandersetzen. Damals wurde das »gänzlich unterlassen«.
* **VwGH Ro 2023/01/0012** (`ECLI:AT:VWGH:2023:RO2023010012.J01`): § 39 Abs 1 erlaubt es, »eine Eingangstüre gewaltsam zu öffnen, um in der Folge eine Wohnung ohne Zustimmung des Verfügungsberechtigten zu betreten und dort zu verweilen«.
* **VwGH 2003/01/0382** (Dokumentnummer `JWR_2003010382_20081113X01`): Für Erhebungen zu einer Zustellung in einer Führerscheinsache gibt es kein Recht, in der Wohnung zu bleiben, wenn der Verfügungsberechtigte die Polizei zum Gehen auffordert.
* **VwGH Ra 2023/01/0304** (`ECLI:AT:VWGH:2024:RA2023010304.L04`): Die Durchsuchung nach § 40 Abs 1 ist »in jedem Fall einer Festnahme zulässig, allerdings ausschließlich zu dem Zweck«, den das Gesetz nennt.
* **VwGH Ra 2021/01/0410** (`ECLI:AT:VWGH:2022:RA2021010410.L04`): Nach welchem Gesetz jemand festgenommen wurde, ist dafür »unerheblich«.
* **VwGH Ra 2023/01/0304** (`ECLI:AT:VWGH:2024:RA2023010304.L08`): Ob ein Ausziehen geboten ist, »ist in jedem Einzelfall zu prüfen«.
* **VwGH Ra 2017/01/0373** (`ECLI:AT:VWGH:2017:RA2017010373.L09`): Die Aufforderung, »sich im entkleideten Zustand zu bücken und solcherart besichtigen zu lassen«, ist streng zu prüfen.

## Befunde

* **Keine Suche beim Betreten** (`spg_betreten_nicht_durchsuchen`): Wer wegen erster Hilfe in die Wohnung darf, darf nicht schon deshalb Schränke durchsuchen. Kästen darf er öffnen, wenn das für die Hilfe nötig ist.
* **Nach dem Angriff gilt die Strafprozessordnung** (`spg_durchsuchen_danach`): Dann erlaubt das SPG keine Durchsuchung von Räumen mehr.
* **Festnahme genügt** (`spg_mensch_durchsuchen`): Ein Verdacht auf einen gefährlichen Gegenstand ist dann nicht nötig. Der Zweck bleibt Sicherheit und Verhinderung der Flucht, nicht die Suche nach Beweisen.
* **Zusehen und jemanden beiziehen** (`spg_durchsuchung_ablauf`, `spg_durchsuchung_bestaetigung`): Bei der Durchsuchung von Räumen gelten Regeln der Strafprozessordnung. Die Polizei muss vorher auffordern, Sie dürfen dabei sein und eine Vertrauensperson holen, und binnen 24 Stunden bekommen Sie eine Bestätigung. Das alles gilt nicht, wenn es den Zweck vereiteln würde.
* **Wer durchsucht** (`spg_durchsuchung_durch_wen`): jemand desselben Geschlechts oder ein Arzt, außer das Warten würde den Zweck gefährden.
* **Im Körper sucht nur ein Arzt** (`spg_koerper_durchsuchen`).
* **Ticket verloren** (`spg_grossveranstaltung`): Wer die Kontrolle verweigert, kommt nicht hinein und bekommt vom Bund kein Geld zurück. Mit Zwang durchsucht wird er deshalb nicht.
* **Demonstration:** Für Versammlungen gibt es keine solche Anordnung (`spg_grossveranstaltung`).

## Auslegung

* **Räume:** Auch die Wohnung ist ein Raum. Der Schutz des Hausrechts nach der Verfassung wird hier nicht gesondert geprüft.
* **Weder vor noch nach einem Angriff:** Droht kein Angriff, darf die Polizei Räume nur nach einem gefährdeten Menschen durchsuchen, etwa nach einem Verletzten.
* **Regeln aus anderen Gesetzen:** Für den Ablauf gelten sinngemäß die §§ 96 (`NOR40217879`), 121 (`NOR40050580`) und 122 (`NOR40092931`) StPO, für die Frage, wer durchsucht, § 5 Abs 3 der Richtlinien-Verordnung (`NOR12064330`).
* **Beginn der 24 Stunden:** wie in `StPO.Durchsuchung` ab Beginn der Durchsuchung.
* **Zweck der Durchsuchung Festgenommener:** Dient sie nicht der Sicherheit oder der Verhinderung einer Flucht, hält das Modell sie nach § 40 Abs 1 für unzulässig.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. § 39 gilt so seit 1. Jänner 2008, § 40 seit 1. Mai 1993, § 41 seit 23. Juli 2024.

## Nicht modelliert

* @nicht-modelliert p39/abs4/satz2: Öffnen von Zollverschlüssen.
* § 121 Abs 2 letzter Satz StPO: Vertreter der Kammer oder des Medieninhabers bei Durchsuchungen in Berufsräumen. Sonst siehe `StPO.Durchsuchung`.
* @nicht-modelliert p41/abs2/satz1, p41/abs3/satz1: Kundmachung und Inhalt der Verordnung.
* Durchsuchung in einer Waffenverbotszone (siehe `SPG.Platzverbot`) und nach Schlüsseln (siehe `SPG.BetretungsverbotAblauf`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 39, 40, 41 SPG, VwGH Ro 2023/01/0012, Ra 2023/01/0304, Ra 2021/01/0410 | `spg_betreten`, `spg_betreten_nicht_durchsuchen`, `spg_durchsuchen_danach`, `spg_durchsuchen_ohne_angriff`, `spg_durchsuchung_ablauf`, `spg_durchsuchung_bestaetigung`, `spg_durchsuchung_durch_wen`, `spg_transportmittel`, `spg_mensch_durchsuchen`, `spg_koerper_durchsuchen`, `spg_grossveranstaltung`, `spg_grossveranstaltung_dauer`

namespace AustrianLawLean.SPG.Durchsuchung

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Räume, Grundstücke und Fahrzeuge -/

/-- Wofür die Polizei hineinwill. -/
inductive Zweck where
  /-- Erste allgemeine Hilfeleistung (§ 19). `erforderlich`: Das Betreten ist dafür erforderlich. -/
  | hilfeleistung (erforderlich : Wertung)
  | angriffAbwehren (erforderlich : Wertung)
  /-- Durch das Betreten lässt sich ein sonst zulässiger Waffengebrauch vermeiden. -/
  | waffengebrauchVermeiden (moeglich : Wertung)
  /-- Etwa eine Zustellung oder eine Befragung. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 39 Abs 1 und 2: Darf die Polizei Wohnung, Grundstück oder Fahrzeug ohne Zustimmung betreten?
    * @key p39/abs1
    * @key p39/abs2 -/
def Zweck.betretenErlaubt : Zweck → Wertung
  | .hilfeleistung erforderlich | .angriffAbwehren erforderlich => erforderlich
  | .waffengebrauchVermeiden moeglich => moeglich
  | .anderer => nein

/-- § 39 Abs 5: Darf sie dort Kästen, Taschen und andere Behältnisse öffnen? Es gelten die Voraussetzungen des Abs 1, nicht die des Abs 2. -/
def Zweck.behaeltnisOeffnen : Zweck → Wertung
  | .hilfeleistung erforderlich | .angriffAbwehren erforderlich => erforderlich
  | .waffengebrauchVermeiden _ | .anderer => nein

/-- Was die Polizei sucht. -/
inductive Gesucht where
  /-- Ein Mensch, dessen Leben oder Gesundheit unmittelbar gefährdet erscheint. -/
  | gefaehrdeterMensch
  /-- Ein Mensch, von dem ein gefährlicher Angriff ausgeht. -/
  | angreifer
  /-- Eine Sache, die für einen gefährlichen Angriff bestimmt ist. -/
  | sacheFuerAngriff
  /-- Etwa Beweismittel oder Diebsgut. -/
  | anderes
  deriving DecidableEq, Repr

/-- Zeitpunkt der Suche. -/
inductive Zeit where
  /-- Es gibt keinen Angriff, und es steht auch keiner bevor. -/
  | ohneAngriff
  | vorOderWaehrendDesAngriffs
  | nachDemAngriff
  deriving DecidableEq, Repr

/-- § 39 Abs 3, Abs 5, Abs 7 Satz 1, Abs 8: Darf die Polizei nach dem SPG Räume, Fahrzeuge und Behältnisse durchsuchen? `dientDerSuche`: Die Durchsuchung dient dieser Suche. `verhaeltnismaessig`: Sie wahrt die Verhältnismäßigkeit (§ 29) und schont Berufsgeheimnisse so weit wie möglich.
    Ohne Angriff bleibt nur die Suche nach dem gefährdeten Menschen.
    Nach dem Angriff gilt nur die Strafprozessordnung; die Antwort betrifft dann nur das SPG.
    * @key p39/abs3/satz1
    * @key p39/abs3/z1
    * @key p39/abs3/z2
    * @key p39/abs3/z3
    * @key p39/abs5
    * @key p39/abs7/satz1
    * @key p39/abs8 -/
def durchsuchenErlaubt (g : Gesucht) (z : Zeit) (dientDerSuche verhaeltnismaessig : Wertung) : Wertung :=
  let gegenstand := match g, z with
    | .anderes, _ | _, .nachDemAngriff => false
    | .gefaehrdeterMensch, _ | _, .vorOderWaehrendDesAngriffs => true
    | _, .ohneAngriff => false
  und (ofBool gegenstand) (und dientDerSuche verhaeltnismaessig)

/-- Wie die Polizei Räume, Fahrzeuge oder Behältnisse durchsucht hat. -/
structure Ablauf where
  /-- Vorher unter Angabe der Gründe aufgefordert, die Suche zuzulassen oder das Gesuchte herauszugeben (§ 121 Abs 1 StPO). -/
  aufgefordert : Bool
  /-- Der Betroffene durfte dabei sein. Fehlte er, waren ein erwachsener Mitbewohner oder zwei unbeteiligte Personen dabei (§ 121 Abs 2 StPO). -/
  jemandDabei : Bool
  /-- Eine gewünschte Vertrauensperson wurde zugelassen (§ 121 Abs 2 StPO). -/
  vertrauenspersonZugelassen : Bool
  /-- Aufsehen und Störungen wurden so gering wie möglich gehalten (§ 121 Abs 3 StPO). -/
  geschont : Wertung
  /-- Für Zufallsfunde gibt es ein eigenes Protokoll und einen Bericht an die Staatsanwaltschaft, oder es gab keine (§ 122 Abs 2 StPO). -/
  zufallsfundeProtokolliert : Bool
  /-- Über die Durchsuchung gibt es ein Protokoll (§ 96 StPO). -/
  protokolliert : Bool
  /-- Die Bestätigung nach § 122 Abs 3 StPO, gerechnet in `StPO.Durchsuchung`. -/
  bestaetigung : StGG.Hausrecht.ZustellErgebnis
  gefahrImVerzug : Wertung
  deriving DecidableEq, Repr

/-- § 39 Abs 7 Satz 2: Hat die Polizei die sinngemäß geltenden §§ 96, 121 und 122 Abs 2 und 3 StPO eingehalten? `zweckVereitelt`: Die Regeln einzuhalten würde den Zweck der Suche vereiteln; dann gelten sie nicht. Von Aufforderung und Beiziehung darf die Polizei auch bei Gefahr im Verzug absehen.
    * @key p39/abs7/satz2 -/
def Ablauf.eingehalten (a : Ablauf) (zweckVereitelt : Wertung) : Wertung := oder zweckVereitelt
  (und (StPO.Durchsuchung.aufforderungGenuegt a.aufgefordert a.gefahrImVerzug) (und (oder (ofBool a.jemandDabei) a.gefahrImVerzug)
    (und a.geschont (ofBool (a.vertrauenspersonZugelassen && a.zufallsfundeProtokolliert && a.protokolliert && a.bestaetigung != .versaeumt)))))

/-- § 39 Abs 4 Satz 1: Darf sie Transportmittel durchsuchen? `ortPasst`: entlang eines vom internationalen Durchzugsverkehr benützten Weges oder in unmittelbarer Umgebung eines Flughafens. `anzunehmen`: Bestimmte Tatsachen sprechen dafür, dass mit solchen Transportmitteln Straftaten über die Grenze begangen werden.
    * @key p39/abs4/satz1 -/
def transportmittelDurchsuchen (ortPasst anzunehmen verhaeltnismaessig : Wertung) : Wertung := und ortPasst (und anzunehmen verhaeltnismaessig)

/-- § 39 Abs 6: Darf sie herrenlose Taschen öffnen, etwa an einem Bahnhof? `anfaellig`: Der Ort ist für Angriffe gegen viele Menschen besonders anfällig. `erkennbarBeiJemandem`: Die Tasche gehört erkennbar jemandem, der auf sie aufpasst.
    * @key p39/abs6 -/
def herrenloseTascheOeffnen (anfaellig erkennbarBeiJemandem verhaeltnismaessig : Wertung) : Wertung := und anfaellig (und (nicht erkennbarBeiJemandem) verhaeltnismaessig)

/-! ## Menschen -/

/-- Wer durchsucht werden soll. -/
inductive Person where
  /-- Festgenommen, gleich nach welchem Gesetz. `fuerSicherheit`: Die Durchsuchung soll verhindern, dass er sich oder andere gefährdet oder flüchtet. -/
  | festgenommen (fuerSicherheit : Wertung)
  /-- Nicht festgenommen. `zusammenhang`: Bestimmte Tatsachen sprechen für einen Zusammenhang mit einem gefährlichen Angriff gegen Leben, Gesundheit, Freiheit oder Eigentum. `gefaehrlicherGegenstand`: und dafür, dass er etwas bei sich hat, von dem Gefahr ausgeht. -/
  | andere (zusammenhang gefaehrlicherGegenstand : Wertung)
  deriving DecidableEq, Repr

/-- § 40 Abs 1 bis 3: Darf die Polizei ihn und die Taschen, die er bei sich hat, durchsuchen?
    * @key p40/abs1
    * @key p40/abs2
    * @key p40/abs3 -/
def Person.durchsuchen (p : Person) (verhaeltnismaessig : Wertung) : Wertung := und verhaeltnismaessig (match p with
  | .festgenommen fuerSicherheit => fuerSicherheit
  | .andere zusammenhang gegenstand => und zusammenhang gegenstand)

/-- § 5 Abs 3 der Richtlinien-Verordnung: Darf dieser Beamte einen Menschen durchsuchen? `aufschubGefaehrdetZweck`: Auf jemand anderen zu warten würde den Zweck gefährden. `nurAbgelegteKleidung`: Durchsucht wird nur Kleidung, die sich ohne Verletzung des Anstands ablegen lässt, etwa eine Jacke. -/
def darfSelbstDurchsuchen (gleichesGeschlecht arzt : Bool) (aufschubGefaehrdetZweck nurAbgelegteKleidung : Wertung) : Wertung :=
  oder (ofBool (gleichesGeschlecht || arzt)) (oder aufschubGefaehrdetZweck nurAbgelegteKleidung)

/-- Wie weit die Durchsuchung geht. -/
inductive Umfang where
  | kleidung
  /-- Den Körper besichtigen. -/
  | koerperAussen
  /-- Im Körper suchen. -/
  | koerperInnen
  deriving DecidableEq, Repr

/-- § 40 Abs 4: Darf so weit durchsucht werden? `verstecktAnzunehmen`: Bestimmte Tatsachen sprechen dafür, dass etwas im Körper versteckt ist. `durchArzt`: Ein Arzt durchsucht.
    * @key p40/abs4 -/
def Umfang.erlaubt (u : Umfang) (durchsuchungErlaubt verstecktAnzunehmen : Wertung) (durchArzt : Bool) : Wertung := match u with
  | .kleidung | .koerperAussen => durchsuchungErlaubt
  | .koerperInnen => und durchsuchungErlaubt (und verstecktAnzunehmen (ofBool durchArzt))

/-! ## Zutritt nur mit Durchsuchung -/

inductive Anlass where
  | grossveranstaltung
  /-- Einrichtung oder Anlage, die für Angriffe gegen viele Menschen besonders anfällig ist. -/
  | anfaelligeAnlage
  /-- Versammlung nach dem Versammlungsgesetz. -/
  | versammlung
  | andererAnlass
  deriving DecidableEq, Repr

/-- § 41 Abs 1: Muss die Behörde den Zutritt mit Verordnung von der Durchsuchung abhängig machen? `gewaltAnzunehmen`: Bestimmte Tatsachen sprechen für nicht bloß vereinzelte Gewalttätigkeiten oder eine größere Zahl gefährlicher Angriffe gegen Leben oder Gesundheit.
    * @key p41/abs1/satz1
    * @key p41/abs1/z1
    * @key p41/abs1/z2
    * @key p41/abs1/s1 -/
def Anlass.mussAnordnen (a : Anlass) (gewaltAnzunehmen : Wertung) : Wertung := und (ofBool (a == .grossveranstaltung || a == .anfaelligeAnlage)) gewaltAnzunehmen

/-- Folge am Eingang. -/
inductive Einlass where
  /-- Die Polizei darf Kleidung, Taschen und Auto durchsuchen. -/
  | nachDurchsuchung
  /-- Sie darf vom Zutritt ausschließen; der Bund ersetzt den Ticketpreis nicht. -/
  | ausgeschlossenOhneErsatzVomBund
  /-- § 41 greift nicht ein. -/
  | keineRegel
  deriving DecidableEq, Repr

/-- § 41 Abs 4: Was darf die Polizei am Eingang?
    * @key p41/abs4/satz1
    * @key p41/abs4/satz2 -/
def einlass (verordnungGilt laesstSichDurchsuchen : Bool) : Einlass :=
  if !verordnungGilt then .keineRegel else if laesstSichDurchsuchen then .nachDurchsuchung else .ausgeschlossenOhneErsatzVomBund

/-- § 41 Abs 2 Satz 2, Abs 3 Satz 2: Darf eine Verordnung mehrere Veranstaltungen erfassen? `stundenspanne`: innerhalb wie vieler Stunden sie stattfinden.
    * @key p41/abs2/satz2 -/
def mehrereErfasst (a : Anlass) (gleichartig : Wertung) (stundenspanne : Nat) : Wertung := und (ofBool (a == .grossveranstaltung && decide (stundenspanne ≤ 48))) gleichartig

/-- § 41 Abs 3 Satz 2: Gilt die Verordnung noch? `tageSeitWirksamkeit`: volle Tage seit dem Inkrafttreten. Fällt die Gefahr vorher weg, muss die Behörde sie aufheben.
    * @key p41/abs3/satz2 -/
def verordnungGilt (veranstaltungVorbei aufgehoben : Bool) (tageSeitWirksamkeit : Nat) : Bool := !veranstaltungVorbei && !aufgehoben && decide (tageSeitWirksamkeit < 7)

/-! ## Sätze -/

/-- In die Wohnung darf die Polizei für Hilfe, Abwehr oder um einen Waffengebrauch zu vermeiden, nicht für eine Zustellung. -/
theorem spg_betreten :
    (Zweck.hilfeleistung ja).betretenErlaubt = ja ∧ (Zweck.hilfeleistung nein).betretenErlaubt = nein ∧ (Zweck.angriffAbwehren ja).betretenErlaubt = ja ∧
    (Zweck.angriffAbwehren offen).betretenErlaubt = offen ∧ (Zweck.waffengebrauchVermeiden ja).betretenErlaubt = ja ∧ Zweck.anderer.betretenErlaubt = nein := by
  decide

/-- Befund: Betreten heißt nicht durchsuchen. Behältnisse darf die Polizei für Hilfe und Abwehr öffnen, nicht aber, wenn sie nur einen Waffengebrauch vermeiden will. Nach Beweismitteln darf sie nach dem SPG nicht suchen. -/
theorem spg_betreten_nicht_durchsuchen :
    (Zweck.hilfeleistung ja).behaeltnisOeffnen = ja ∧ (Zweck.angriffAbwehren ja).behaeltnisOeffnen = ja ∧ (Zweck.waffengebrauchVermeiden ja).behaeltnisOeffnen = nein ∧
    Zweck.anderer.behaeltnisOeffnen = nein ∧ durchsuchenErlaubt .anderes .vorOderWaehrendDesAngriffs ja ja = nein ∧
    ([Gesucht.gefaehrdeterMensch, .angreifer, .sacheFuerAngriff].all fun g => durchsuchenErlaubt g .vorOderWaehrendDesAngriffs ja ja == ja) = true := by
  decide

/-- Befund: Ist der Angriff vorbei, erlaubt das SPG die Durchsuchung nicht mehr. Davor muss sie der Suche dienen und verhältnismäßig sein. -/
theorem spg_durchsuchen_danach :
    (∀ g d v, durchsuchenErlaubt g .nachDemAngriff d v = nein) ∧ durchsuchenErlaubt .angreifer .vorOderWaehrendDesAngriffs nein ja = nein ∧
    durchsuchenErlaubt .angreifer .vorOderWaehrendDesAngriffs ja nein = nein ∧ durchsuchenErlaubt .angreifer .vorOderWaehrendDesAngriffs ja offen = offen := by
  refine ⟨fun g d v => ?_, by decide⟩
  cases g <;> cases d <;> cases v <;> rfl

/-- Ohne Angriff darf die Polizei Räume nach einem Verletzten durchsuchen, nicht nach einem Angreifer oder einer Waffe. -/
theorem spg_durchsuchen_ohne_angriff :
    durchsuchenErlaubt .gefaehrdeterMensch .ohneAngriff ja ja = ja ∧ durchsuchenErlaubt .angreifer .ohneAngriff ja ja = nein ∧
    durchsuchenErlaubt .sacheFuerAngriff .ohneAngriff ja ja = nein ∧ durchsuchenErlaubt .anderes .ohneAngriff ja ja = nein := by
  decide

/-- Eine Durchsuchung, bei der alles eingehalten ist. -/
def beispielAblauf : Ablauf := ⟨true, true, true, ja, true, true, .rechtzeitig, nein⟩

/-- Befund: Aufforderung, Anwesenheit, Vertrauensperson, Protokoll und Bestätigung gehören zu jeder Durchsuchung von Räumen. Nur Aufforderung und Beiziehung entfallen bei Gefahr im Verzug, alles nur, wenn es den Zweck vereiteln würde. -/
theorem spg_durchsuchung_ablauf :
    let a := beispielAblauf
    a.eingehalten nein = ja ∧ { a with aufgefordert := false }.eingehalten nein = nein ∧ { a with aufgefordert := false, gefahrImVerzug := ja }.eingehalten nein = ja ∧
    { a with jemandDabei := false }.eingehalten nein = nein ∧ { a with jemandDabei := false, gefahrImVerzug := ja }.eingehalten nein = ja ∧
    { a with vertrauenspersonZugelassen := false }.eingehalten nein = nein ∧ { a with vertrauenspersonZugelassen := false, gefahrImVerzug := ja }.eingehalten nein = nein ∧
    { a with geschont := nein }.eingehalten nein = nein ∧ { a with zufallsfundeProtokolliert := false }.eingehalten nein = nein ∧ { a with protokolliert := false }.eingehalten nein = nein ∧
    { a with bestaetigung := .versaeumt }.eingehalten nein = nein ∧ { a with bestaetigung := .nochNichtFaellig }.eingehalten nein = ja ∧
    { a with protokolliert := false }.eingehalten ja = ja ∧ { a with protokolliert := false }.eingehalten offen = offen := by
  decide

/-- Befund: Die Bestätigung über die Durchsuchung muss binnen 24 Stunden da sein, sonst ist die Durchsuchung nicht richtig abgelaufen. -/
theorem spg_durchsuchung_bestaetigung :
    let beginn := PersFrBVG.Festnahme.Zeitpunkt.um ⟨2027, 3, 1⟩ 10 0
    let mit := fun z => { beispielAblauf with bestaetigung := StPO.Durchsuchung.pruefeBestaetigung beginn z (PersFrBVG.Festnahme.Zeitpunkt.um ⟨2027, 3, 3⟩ 10 0) }
    (mit (some (.um ⟨2027, 3, 2⟩ 10 0))).eingehalten nein = ja ∧ (mit (some (.um ⟨2027, 3, 2⟩ 10 1))).eingehalten nein = nein ∧ (mit none).eingehalten nein = nein := by
  decide +kernel

/-- Befund: Einen Menschen durchsucht jemand desselben Geschlechts oder ein Arzt. Ausnahmen gelten, wenn das Warten den Zweck gefährden würde, und für die abgelegte Jacke. -/
theorem spg_durchsuchung_durch_wen :
    darfSelbstDurchsuchen true false nein nein = ja ∧ darfSelbstDurchsuchen false true nein nein = ja ∧ darfSelbstDurchsuchen false false nein nein = nein ∧
    darfSelbstDurchsuchen false false ja nein = ja ∧ darfSelbstDurchsuchen false false nein ja = ja ∧ darfSelbstDurchsuchen false false offen nein = offen := by
  decide

/-- Transportmittel an Durchzugsrouten und herrenlose Taschen an anfälligen Orten. -/
theorem spg_transportmittel :
    transportmittelDurchsuchen ja ja ja = ja ∧ transportmittelDurchsuchen nein ja ja = nein ∧ transportmittelDurchsuchen ja nein ja = nein ∧ transportmittelDurchsuchen ja ja nein = nein ∧
    herrenloseTascheOeffnen ja nein ja = ja ∧ herrenloseTascheOeffnen ja ja ja = nein ∧ herrenloseTascheOeffnen nein nein ja = nein ∧ herrenloseTascheOeffnen ja nein nein = nein := by
  decide

/-- Befund: Festgenommene dürfen zu ihrer und anderer Sicherheit durchsucht werden, andere nur bei beidem: Zusammenhang mit einem Angriff und gefährlichem Gegenstand. -/
theorem spg_mensch_durchsuchen :
    (Person.festgenommen ja).durchsuchen ja = ja ∧ (Person.festgenommen nein).durchsuchen ja = nein ∧ (Person.festgenommen ja).durchsuchen nein = nein ∧
    (Person.andere ja ja).durchsuchen ja = ja ∧ (Person.andere ja nein).durchsuchen ja = nein ∧ (Person.andere nein ja).durchsuchen ja = nein ∧ (Person.andere ja offen).durchsuchen ja = offen := by
  decide

/-- Befund: Im Körper sucht nur ein Arzt, und nur, wenn dort etwas versteckt sein dürfte. -/
theorem spg_koerper_durchsuchen :
    Umfang.kleidung.erlaubt ja nein false = ja ∧ Umfang.koerperAussen.erlaubt ja nein false = ja ∧ Umfang.koerperInnen.erlaubt ja ja true = ja ∧
    Umfang.koerperInnen.erlaubt ja ja false = nein ∧ Umfang.koerperInnen.erlaubt ja nein true = nein ∧ Umfang.koerperInnen.erlaubt nein ja true = nein ∧ Umfang.kleidung.erlaubt nein ja true = nein := by
  decide

/-- Befund: Mit Verordnung kommt nur hinein, wer sich durchsuchen lässt. Für Versammlungen gibt es sie nicht. -/
theorem spg_grossveranstaltung :
    Anlass.grossveranstaltung.mussAnordnen ja = ja ∧ Anlass.anfaelligeAnlage.mussAnordnen ja = ja ∧ Anlass.versammlung.mussAnordnen ja = nein ∧ Anlass.andererAnlass.mussAnordnen ja = nein ∧
    Anlass.grossveranstaltung.mussAnordnen offen = offen ∧ einlass true true = .nachDurchsuchung ∧ einlass true false = .ausgeschlossenOhneErsatzVomBund ∧
    einlass false false = .keineRegel := by
  decide

/-- Die Verordnung endet mit der Veranstaltung, spätestens nach einer Woche. Mehrere gleichartige Veranstaltungen darf sie nur innerhalb von 48 Stunden erfassen. -/
theorem spg_grossveranstaltung_dauer :
    verordnungGilt false false 6 = true ∧ verordnungGilt false false 7 = false ∧ verordnungGilt true false 1 = false ∧ verordnungGilt false true 1 = false ∧
    mehrereErfasst .grossveranstaltung ja 48 = ja ∧ mehrereErfasst .grossveranstaltung ja 49 = nein ∧ mehrereErfasst .anfaelligeAnlage ja 48 = nein ∧
    mehrereErfasst .grossveranstaltung nein 48 = nein := by
  decide

end AustrianLawLean.SPG.Durchsuchung
