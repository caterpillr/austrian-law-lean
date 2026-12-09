import AustrianLawLean.EWG.Begriffe
import AustrianLawLean.EWG.Fernwaerme

/-!
# Erneuerbare-Wärme-Gesetz: Verbot fossiler Heizungen im Neubau (§§ 1, 3, 4, 5, 6 EWG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Erneuerbare-Wärme-Gesetz (EWG, BGBl. I Nr. 8/2024,
Gesetzesnummer 20012541): § 1 (`NOR40260597`), § 3 (`NOR40260599`), § 4 (`NOR40260600`), § 5 (`NOR40260601`), § 6 (`NOR40260602`). In
Kraft seit 29. Februar 2024. Eine kundgemachte spätere Fassung gibt es nicht.

Zitate:
* **§ 3 Abs 1 EWG:** „Ab dem Inkrafttreten dieser Bestimmung ist die Errichtung einer oder mehrerer Anlagen zur
  Wärmebereitstellung für neue Baulichkeiten, die mit fossilen Brennstoffen betrieben werden können, unzulässig. Ebenso
  unzulässig ist die Errichtung einer odere mehrerer Anlagen zum Anschluss an Fernwärme, die nicht qualitätsgesichert ist.“
* **§ 3 Abs 2 EWG:** „Abs. 1 ist nicht anzuwenden für dezentrale Anlagen, die für den Betrieb mit fossilen Brennstoffen geeignet
  sind, und für zentrale Anlagen, die für den Betrieb mit gasförmigen fossilen Brennstoffen geeignet sind, sowie Anschlüsse an nicht
  qualitätsgesicherte Fernwärme, a) .für die gemäß den bis dahin geltenden bundes- oder landesrechtlichen Regelungen keine Zulassung
  erforderlich und das Rechtsgeschäft über den Erwerb der Anlage vor dem Inkrafttreten dieser Bestimmung abgeschlossen war; b) .für
  die vor dem Inkrafttreten dieser Bestimmung eine Zulassung beantragt wurde; anhängige Verfahren sind nach den bisher geltenden
  Bestimmungen zu beenden.“
* **§ 3 Abs 3 EWG:** „Abs. 1 gilt nicht für Anlagen, die mit erneuerbarem Gas aus eigenen Erzeugungsanlagen betrieben und über eine
  direkte Leitung von der Erzeugungsanlage beliefert werden.“
* **§ 1 EWG (Verfassungsbestimmung):** „Die Erlassung und Aufhebung von Vorschriften, wie sie in diesem Bundesgesetz enthalten sind,
  sind auch in jenen Belangen Bundessache, hinsichtlich derer das B-VG etwas anderes bestimmt. Die in diesen Belangen nach dem B-VG
  zuständige Gesetzgebung bleibt insoweit zuständig für Vorschriften, die mit jenen nach diesem Bundesgesetz nicht in Widerspruch
  stehen.“
* **§ 4 EWG:** „Die Bestimmungen dieses Bundesgesetzes sind von den, gemäß den einschlägigen bundes- oder landesgesetzlichen
  Vorschriften zuständigen Behörden zu vollziehen.“
* **§ 6 Abs 1 EWG:** „(Verfassungsbestimmung) § 1 tritt mit dem der Kundmachung folgenden Tag in Kraft. Zugleich treten die
  Bestimmungen des Ölkesseleinbauverbotsgesetzes (ÖKEVG 2019), BGBl. I Nr. 6/2020, außer Kraft; dieses ist auf bis zu diesem Zeitpunkt
  anhängige Verfahren weiterhin anzuwenden.“
* **§ 6 Abs 2 EWG:** „Die übrigen Bestimmungen dieses Bundesgesetzes treten mit dem der Kundmachung folgenden Tag in Kraft.“
* **§ 5 EWG (Notifikation):** „Dieses Bundesgesetz wurde unter Einhaltung der Bestimmungen der Richtlinie (EU) 2015/1535 über ein
  Informationsverfahren auf dem Gebiet der technischen Vorschriften und der Vorschriften für die Dienste der Informationsgesellschaft,
  ABl. Nr. L 241 vom 17.09.2015 S. 1, notifiziert (Notifikationsnummer: xxx).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EWG §3"`, `"EWG 2024 §3"` (Justiz und Verwaltungsgerichtshof): kein Treffer zum Erneuerbare-Wärme-Gesetz
(der einzige Treffer je Gericht betrifft die Europäische Wirtschaftsgemeinschaft). Keine Entscheidung zum Verbot und zu den Ausnahmen.

## Befunde

* **Der Neubau darf keine Anlage bekommen, die fossil betrieben werden kann (`zentrale_oelheizung_nie_ausgenommen`,
  `waermepumpe_kein_verbotstatbestand`):** § 3 Abs 1 verbietet die Errichtung von Anlagen zur Wärmebereitstellung für neue
  Baulichkeiten, die mit fossilen Brennstoffen betrieben werden **können**; es kommt auf die Eignung an, nicht auf den tatsächlichen
  Betrieb. Eine Wärmepumpe (nur nicht fossile Energieträger) löst das Verbot nicht aus.
* **Nur Altfälle sind ausgenommen, und nur für drei Arten von Anlagen (`ausnahme_nur_fuer_drei_gruppen`, `uebergang_beispiele`):** § 3 Abs 2
  nimmt dezentrale fossil geeignete Anlagen, zentrale für gasförmige fossile Brennstoffe geeignete Anlagen und Anschlüsse an nicht
  qualitätsgesicherte Fernwärme aus, wenn (a) keine Zulassung nötig war und das Rechtsgeschäft über den Erwerb der Anlage vor dem
  29. Februar 2024 geschlossen wurde oder (b) vor diesem Tag eine Zulassung beantragt wurde. Eine **zentrale** Öl-, Kohle- oder
  Flüssiggasanlage ist nach Abs 2 nie ausgenommen (`zentrale_oelheizung_nie_ausgenommen`; nur Abs 3 kann sie noch ausnehmen). Ein am 29. Februar 2024 oder später gestellter
  Antrag begründet keine Ausnahme (`antrag_nach_inkrafttreten_keine_ausnahme`).
* **Eigenerzeugtes erneuerbares Gas ist ausgenommen (`uebergang_beispiele`):** Anlagen, die mit erneuerbarem Gas aus eigenen
  Erzeugungsanlagen betrieben und über eine direkte Leitung beliefert werden, fallen nicht unter Abs 1 (Abs 3), auch wenn sie fossil
  betrieben werden könnten.
* **Das Gesetz selbst enthält keine Strafbestimmung (§§ 1 bis 6):** Es ordnet das Verbot an (§ 3), überlässt den Vollzug den nach
  Bundes- oder Landesrecht zuständigen Behörden (§ 4) und kennt keine Verwaltungsstrafe. Die Rechtsfolge einer verbotenen Anlage
  (Untersagung, Beseitigung, Strafe) steht, wenn überhaupt, in den Bauordnungen der Länder; das Modell gibt deshalb nur
  `unzulaessig`, keine Strafe an.
* **Das Verbot trifft den Anschluss an nicht qualitätsgesicherte Fernwärme (`fernwaerme_anschluss_beispiele`):** Ein Anschluss an
  qualitätsgesicherte Fernwärme löst nichts aus; ein Anschluss an ein Netz, das keine „Fernwärme“ im Sinn von § 2 Abs 1 Z 12 ist
  (zwei Gebäude auf einer Liegenschaft), erfüllt den Wortlaut des Satzes 2 nicht (`keinVerbotstatbestand`, nicht „erlaubt“).

**Annahmen:** Die Ausnahmen nach Abs 2 lit a und b gelten für alle drei genannten Gruppen (so ist der Satz gegliedert: Die lit a
und b stehen hinter der Aufzählung „dezentrale Anlagen …, zentrale Anlagen … sowie Anschlüsse …“ und nehmen auf Zulassung,
Rechtsgeschäft und Verfahren Bezug). **Lesart,
gestützt auf die Erläuterungen zur Regierungsvorlage 2268 der Beilagen XXVII. GP, keine Entscheidung:** Die Erläuterungen nennen § 3 Abs 2
insgesamt eine Übergangsbestimmung: „§ 3 Abs. 2 beinhaltet zudem Übergangsbestimmungen für bereits laufende Geschäftsfälle und Verfahren,
die nach den bisher geltenden gesetzlichen Bestimmungen zu behandeln sind.“ und am Schluss „§ 3 Abs. 2 beinhaltet Übergangsbestimmungen für im
Zeitpunkt der Kundmachung laufende Geschäftsfälle und anhängige Verfahren, die nach den bisher geltenden gesetzlichen Bestimmungen zu behandeln
sind; § 3 Abs. 3 bezeichnet Anlagen, die vom Gebot des § 3 Abs. 1 ausgenommen sind.“ Das stützt die Annahme für alle drei Gruppen. Offen
bleibt, ob „Rechtsgeschäft über den Erwerb der Anlage“ (lit a) auf einen Fernwärmeanschluss passt (Wortlautfrage; die Materialien sagen
nicht, dass der Fernwärmeanschluss selbst keine Folgen auslöse); das Modell behandelt den Abschluss des Anschlussvertrags wie den Erwerb
(`abs2Gruppe`, `uebergangsgrund`). Der zweite Satz des Abs 1 (Anschluss an nicht qualitätsgesicherte Fernwärme) gilt wie der erste
für neue Baulichkeiten (Überschrift des Paragraphen: „Wärmebereitstellung für neue Baulichkeiten“). Die Eignung für gasförmige fossile
Brennstoffe trifft nach dem Wortlaut auch eine zentrale Anlage, die daneben fossile Brennstoffe anderer Art verwenden kann;
fossiles Flüssiggas (Z 7) zählt nicht zu den „gasförmigen fossilen Brennstoffen“ (Z 8). Als Tag des Inkrafttretens gilt der 29. Februar
2024 (RIS); „vor dem Inkrafttreten“ heißt vor diesem Tag. Das Rechtsgeschäft über den Erwerb der Anlage ist der Tag, an dem es
abgeschlossen wurde (Parameter).

## Nicht modelliert

* Welche Zulassung (Baubewilligung, Anzeige, gewerberechtliche Genehmigung) „erforderlich“ ist und wann sie als „beantragt“ gilt, sowie das
  Fortgelten der bisherigen Bestimmungen für anhängige Verfahren (Parameter keineZulassungErforderlich und zulassungBeantragtAm im Sachverhalt).
* Die Landesbauordnungen und ihre Regelungen zu Heizungen (Verbote, Anschlusspflichten, Strafen): Ob dort Heizungsverbote stehen, wurde
  für dieses Paket nicht im Wortlaut gelesen; sie sind hier nicht abgebildet (siehe `Bauordnung`).
* Das Ölkesseleinbauverbotsgesetz (ÖKEVG 2019), das nach § 6 Abs 1 mit dem Inkrafttreten außer Kraft trat und für anhängige Verfahren
  weiter galt.
* Die Verfassungsbestimmung des § 1 (Kompetenzgrundlage) und die Notifikation (§ 5): Text ohne Rechenregel.
* Der Austausch bestehender Heizungen: Das EWG regelt nach dem gelesenen Wortlaut nur die Errichtung für **neue Baulichkeiten**,
  keine Austauschpflicht für bestehende Gebäude (`bestehendes_gebaeude_keine_neue_baulichkeit`). Austausch- und Stilllegungspflichten
  bestehender fossiler Heizungen, falls das Recht sie kennt, stehen nicht in diesem Gesetz.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EWG.Verbot

open Grundlagen
open Begriffe
open Fernwaerme

/-- Was errichtet werden soll (§ 3 Abs 1 EWG). -/
inductive Wesen where
  /-- Eine Anlage zur Wärmebereitstellung (Z 2) mit ihrer Art (zentral oder dezentral) und den Energieträgern, mit denen sie
      betrieben werden kann. -/
  | brennstoffAnlage (art : Anlagenart) (betreibbarMit : List Energietraeger)
  /-- Ein Anschluss an ein Wärmenetz mit der Bewertung nach § 2 Abs 1 Z 12 und 13. -/
  | fernwaermeAnschluss (bewertung : Bewertung)
  deriving DecidableEq, Repr

/-- Der Sachverhalt für § 3 Abs 2 lit a und b: Zulassung und Rechtsgeschäft vor dem Inkrafttreten. -/
structure Uebergang where
  /-- Lit a: Nach den bis dahin geltenden Regelungen war für die Anlage keine Zulassung erforderlich. -/
  keineZulassungErforderlich : Bool := false
  /-- Lit a: Tag, an dem das Rechtsgeschäft über den Erwerb der Anlage abgeschlossen wurde (`none`: nicht abgeschlossen). -/
  erwerbAbgeschlossenAm : Option Datum := none
  /-- Lit b: Tag, an dem die Zulassung beantragt wurde (`none`: nicht beantragt). -/
  zulassungBeantragtAm : Option Datum := none
  deriving DecidableEq, Repr

/-- Ein Vorhaben, soweit § 3 EWG daran anknüpft. -/
structure Vorhaben where
  /-- Neue Baulichkeit im Sinn von § 2 Abs 1 Z 1? -/
  baulichkeit : Baulichkeit
  /-- Was errichtet werden soll. -/
  wesen : Wesen
  /-- Sachverhalt der Übergangsausnahme (Abs 2). -/
  uebergang : Uebergang := {}
  /-- Abs 3: Die Anlage wird mit erneuerbarem Gas aus eigenen Erzeugungsanlagen betrieben und über eine direkte Leitung von der
      Erzeugungsanlage beliefert. -/
  eigenerzeugungDirekteLeitung : Bool := false
  deriving DecidableEq, Repr

/-- Der Grund des Verbots (§ 3 Abs 1 Satz 1 und 2). -/
inductive Verbotsgrund where
  /-- Die Anlage kann mit fossilen Brennstoffen betrieben werden (Satz 1). -/
  | fossileBrennstoffe
  /-- Anschluss an Fernwärme, die nicht qualitätsgesichert ist (Satz 2). -/
  | nichtQualitaetsgesicherteFernwaerme
  deriving DecidableEq, Repr

/-- Welcher Buchstabe der Übergangsausnahme (§ 3 Abs 2) greift. -/
inductive Uebergangsgrund where
  /-- Lit a: keine Zulassung erforderlich und Erwerbsgeschäft vor dem Inkrafttreten abgeschlossen. -/
  | litA
  /-- Lit b: vor dem Inkrafttreten eine Zulassung beantragt. -/
  | litB
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung von § 3 EWG. Kein Ergebnis heißt „rechtlich unbedenklich“: Es geht nur um dieses Gesetz. -/
inductive Zulaessigkeit where
  /-- Keine „neue Baulichkeit“: § 3 knüpft an sie an (§ 2 Abs 1 Z 1). -/
  | keineNeueBaulichkeit
  /-- Es liegt kein Verbotstatbestand des § 3 Abs 1 vor (nicht fossil betreibbar beziehungsweise Fernwärme qualitätsgesichert oder
      keine Fernwärme im Sinn des Gesetzes). -/
  | keinVerbotstatbestand
  /-- Abs 3: erneuerbares Gas aus eigenen Erzeugungsanlagen über direkte Leitung. -/
  | ausnahmeEigenerzeugung
  /-- Abs 2: Ausnahme für Altfälle (lit a oder b). -/
  | ausnahmeUebergang (g : Uebergangsgrund)
  /-- Die Errichtung ist nach § 3 Abs 1 unzulässig. -/
  | unzulaessig (g : Verbotsgrund)
  deriving DecidableEq, Repr

/-- Der Verbotsgrund des Wesens, falls das Wesen ein Verbotstatbestand ist. Satz 1: Anlage, die fossil betrieben werden kann;
    Satz 2: Anschluss an Fernwärme, die nicht qualitätsgesichert ist (nicht: keine Fernwärme im Sinn der Z 12). -/
def verbotsgrund : Wesen → Option Verbotsgrund
  | .brennstoffAnlage _ l => if kannFossilBetreiben l then some .fossileBrennstoffe else none
  | .fernwaermeAnschluss (.nichtQualitaetsgesichert _) => some .nichtQualitaetsgesicherteFernwaerme
  | .fernwaermeAnschluss _ => none

/-- Gehört die Anlage zu den Gruppen, für die § 3 Abs 2 eine Übergangsausnahme vorsieht: dezentrale, für fossile Brennstoffe
    geeignete Anlagen; zentrale, für gasförmige fossile Brennstoffe geeignete Anlagen; Anschlüsse an nicht qualitätsgesicherte
    Fernwärme? (Alle drei Gruppen: Lesart, gestützt auf die Erläuterungen zur RV 2268 d.B. XXVII. GP; Restzweifel bei Fernwärmeanschlüssen, siehe Annahmen.) -/
def abs2Gruppe : Wesen → Bool
  | .brennstoffAnlage .dezentral l => kannFossilBetreiben l
  | .brennstoffAnlage .zentral l => l.any (fun e => decide (e = .gasfoermigFossil))
  | .fernwaermeAnschluss (.nichtQualitaetsgesichert _) => true
  | .fernwaermeAnschluss _ => false

/-- Ob Lit a oder b greift: Lit a: keine Zulassung erforderlich und das Erwerbsgeschäft vor dem Inkrafttreten (29. 2. 2024)
    abgeschlossen; lit b: vor dem Inkrafttreten Zulassung beantragt. Bei einem Fernwärmeanschluss ist „Erwerb der Anlage“ der Abschluss des Anschlussvertrags
    (Lesart, siehe Annahmen). -/
def uebergangsgrund (u : Uebergang) : Option Uebergangsgrund :=
  if u.keineZulassungErforderlich &&
     (match u.erwerbAbgeschlossenAm with | some d => Datum.lt d inkrafttreten | none => false)
  then some .litA
  else if (match u.zulassungBeantragtAm with | some d => Datum.lt d inkrafttreten | none => false)
  then some .litB
  else none

/-- Prüfung von § 3 EWG: Verbot der Errichtung fossil betreibbarer Anlagen und des Anschlusses an nicht qualitätsgesicherte
    Fernwärme für neue Baulichkeiten, mit den Ausnahmen der Abs 2 und 3. -/
def zulaessigkeit (v : Vorhaben) : Zulaessigkeit :=
  if !istNeueBaulichkeit v.baulichkeit then .keineNeueBaulichkeit
  else match verbotsgrund v.wesen with
    | none => .keinVerbotstatbestand
    | some grund =>
      if v.eigenerzeugungDirekteLeitung &&
         (match v.wesen with | .brennstoffAnlage _ _ => true | .fernwaermeAnschluss _ => false)
      then .ausnahmeEigenerzeugung
      else if abs2Gruppe v.wesen then
        match uebergangsgrund v.uebergang with
        | some g => .ausnahmeUebergang g
        | none => .unzulaessig grund
      else .unzulaessig grund

/-- Befund: Eine zentrale Anlage, die nur mit flüssigen oder festen fossilen Brennstoffen oder mit fossilem Flüssiggas
    betrieben werden kann, ist im Neubau stets unzulässig, gleich was der Sachverhalt der Übergangsausnahme sagt (nur Abs 3
    kann sie noch ausnehmen). -/
theorem zentrale_oelheizung_nie_ausgenommen (b : Baulichkeit) (hb : istNeueBaulichkeit b = true) (e : Energietraeger)
    (he : e = .festFossil ∨ e = .fluessigFossil ∨ e = .fluessiggasFossil) (u : Uebergang) :
    zulaessigkeit { baulichkeit := b, wesen := .brennstoffAnlage .zentral [e], uebergang := u }
      = .unzulaessig .fossileBrennstoffe := by
  rcases he with rfl | rfl | rfl <;>
    simp [zulaessigkeit, hb, verbotsgrund, kannFossilBetreiben, istFossil, abs2Gruppe]

/-- Befund: Eine Anlage, die nur mit nicht fossilen Energieträgern betrieben werden kann (Wärmepumpe, Biomasse), erfüllt
    im Neubau keinen Verbotstatbestand. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem waermepumpe_kein_verbotstatbestand (b : Baulichkeit) (hb : istNeueBaulichkeit b = true) (a : Anlagenart)
    (u : Uebergang) (eg : Bool) :
    zulaessigkeit { baulichkeit := b, wesen := .brennstoffAnlage a [.nichtFossil], uebergang := u,
                    eigenerzeugungDirekteLeitung := eg } = .keinVerbotstatbestand := by
  simp [zulaessigkeit, hb, verbotsgrund, kannFossilBetreiben, istFossil]

/-- Befund: Ein bestehendes Gebäude ist keine neue Baulichkeit; § 3 EWG sagt dazu nichts (kein Austauschverbot nach diesem
    Gesetz), gleich welche Anlage eingebaut wird. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem bestehendes_gebaeude_keine_neue_baulichkeit (w : Wesen) (u : Uebergang) (eg : Bool) :
    zulaessigkeit { baulichkeit := .bestehendesGebaeude, wesen := w, uebergang := u, eigenerzeugungDirekteLeitung := eg }
      = .keineNeueBaulichkeit := by
  simp [zulaessigkeit, istNeueBaulichkeit]

/-- Befund: Eine Übergangsausnahme gibt es nur für Anlagen der drei Gruppen des Abs 2: Jedes Vorhaben, das keine
    dieser Gruppen ist, ist im Neubau (ohne Eigenerzeugung) bei Verbotsgrund unzulässig. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem ausnahme_nur_fuer_drei_gruppen (v : Vorhaben) (hb : istNeueBaulichkeit v.baulichkeit = true)
    (hg : abs2Gruppe v.wesen = false) (hE : v.eigenerzeugungDirekteLeitung = false) (g : Verbotsgrund)
    (hv : verbotsgrund v.wesen = some g) : zulaessigkeit v = .unzulaessig g := by
  simp [zulaessigkeit, hb, hv, hg, hE]

/-- Befund: Ein Antrag, der am 29. Februar 2024 oder später gestellt wurde, begründet keine Ausnahme nach lit b; ohne
    Erwerbsgeschäft vor dem Inkrafttreten auch keine nach lit a. -/
theorem antrag_nach_inkrafttreten_keine_ausnahme (u : Uebergang) (d : Datum)
    (hA : u.zulassungBeantragtAm = some d) (hd : Datum.lt d inkrafttreten = false)
    (hE : u.erwerbAbgeschlossenAm = none) : uebergangsgrund u = none := by
  simp [uebergangsgrund, hA, hd, hE]

/-- Nicht-Leerheit: Alle Ausgänge von `zulaessigkeit`: kein Neubau; Wärmepumpe; Fernwärme qualitätsgesichert; eigenerzeugtes Gas;
    Übergang lit a und lit b; unzulässig wegen fossiler Brennstoffe (zentrale Ölheizung, zentrale Gasheizung ohne Altfall) und wegen
    nicht qualitätsgesicherter Fernwärme. -/
theorem uebergang_beispiele :
    let neu : Baulichkeit := .neuesGebaeude
    let gas : Wesen := .brennstoffAnlage .zentral [.gasfoermigFossil]
    -- Kein Neubau.
    zulaessigkeit { baulichkeit := .bestehendesGebaeude, wesen := .brennstoffAnlage .zentral [.fluessigFossil] }
      = .keineNeueBaulichkeit ∧
    -- Wärmepumpe.
    zulaessigkeit { baulichkeit := neu, wesen := .brennstoffAnlage .zentral [.nichtFossil] } = .keinVerbotstatbestand ∧
    -- Qualitätsgesicherte Fernwärme.
    zulaessigkeit { baulichkeit := neu, wesen := .fernwaermeAnschluss .qualitaetsgesichert } = .keinVerbotstatbestand ∧
    -- Zentrale Gasheizung, Antrag vor dem 29. 2. 2024 (lit b).
    zulaessigkeit { baulichkeit := neu, wesen := gas, uebergang := { zulassungBeantragtAm := some ⟨2024, 1, 15⟩ } }
      = .ausnahmeUebergang .litB ∧
    -- Zentrale Gasheizung, Antrag am 29. 2. 2024 (nicht vor dem Inkrafttreten).
    zulaessigkeit { baulichkeit := neu, wesen := gas, uebergang := { zulassungBeantragtAm := some ⟨2024, 2, 29⟩ } }
      = .unzulaessig .fossileBrennstoffe ∧
    -- Dezentrale Gastherme, keine Zulassung nötig und Kauf vor dem Inkrafttreten (lit a).
    zulaessigkeit { baulichkeit := .wiederverwendungVonFundamentenOderAussenbauteilen,
                    wesen := .brennstoffAnlage .dezentral [.gasfoermigFossil, .nichtFossil],
                    uebergang := { keineZulassungErforderlich := true, erwerbAbgeschlossenAm := some ⟨2023, 11, 3⟩ } }
      = .ausnahmeUebergang .litA ∧
    -- Dasselbe, aber Kauf nach dem Inkrafttreten.
    zulaessigkeit { baulichkeit := neu, wesen := .brennstoffAnlage .dezentral [.gasfoermigFossil],
                    uebergang := { keineZulassungErforderlich := true, erwerbAbgeschlossenAm := some ⟨2024, 3, 1⟩ } }
      = .unzulaessig .fossileBrennstoffe ∧
    -- Eigenerzeugtes erneuerbares Gas über eigene Leitung.
    zulaessigkeit { baulichkeit := neu, wesen := gas, eigenerzeugungDirekteLeitung := true } = .ausnahmeEigenerzeugung ∧
    -- Zentrale Ölheizung: unzulässig trotz Antrag vor dem Inkrafttreten.
    zulaessigkeit { baulichkeit := neu, wesen := .brennstoffAnlage .zentral [.fluessigFossil],
                    uebergang := { zulassungBeantragtAm := some ⟨2024, 1, 15⟩ } } = .unzulaessig .fossileBrennstoffe ∧
    -- Anschluss an nicht qualitätsgesicherte Fernwärme.
    zulaessigkeit { baulichkeit := neu, wesen := .fernwaermeAnschluss (.nichtQualitaetsgesichert [.herkunft]) }
      = .unzulaessig .nichtQualitaetsgesicherteFernwaerme ∧
    -- Anschluss an ein Netz, das keine Fernwärme im Sinn des Gesetzes ist.
    zulaessigkeit { baulichkeit := neu, wesen := .fernwaermeAnschluss .keineFernwaermeImSinnDesGesetzes }
      = .keinVerbotstatbestand := by
  decide

/-- Beispiel für den Zusammenhang mit `Fernwaerme`: Ein Anschluss an ein Netz mit 70 Prozent erneuerbarer Energie ohne Plan ist
    nach `Fernwaerme.bewerte` nicht qualitätsgesichert und deshalb im Neubau unzulässig; mit 82 Prozent zulässig. -/
theorem fernwaerme_anschluss_beispiele :
    let netz : Netz := ⟨3, 3, 90⟩
    let gut : Angaben :=
      { ausreichendeLeistungUndMenge := true, preisregelung := true, erneuerbarOderAbwaerme := 82, gesamt := 100 }
    zulaessigkeit { baulichkeit := .neuesGebaeude, wesen := .fernwaermeAnschluss (bewerte netz gut) }
      = .keinVerbotstatbestand ∧
    zulaessigkeit { baulichkeit := .neuesGebaeude,
                    wesen := .fernwaermeAnschluss (bewerte netz { gut with erneuerbarOderAbwaerme := 70 }) }
      = .unzulaessig .nichtQualitaetsgesicherteFernwaerme ∧
    zulaessigkeit { baulichkeit := .neuesGebaeude, wesen := .fernwaermeAnschluss (bewerte ⟨2, 1, 90⟩ gut) }
      = .keinVerbotstatbestand := by
  decide

end AustrianLawLean.EWG.Verbot
