import AustrianLawLean.WEG.Frist
import AustrianLawLean.WEG.Beschluss
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Änderungen durch einen Wohnungseigentümer, Zustimmungsfiktion, Ladestationen (§ 16 WEG 2002)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, § 16 WEG 2002 (`NOR40263403`, in Kraft seit
1. September 2024), CC BY 4.0.

Zitate:
* **§ 16 Abs 2 Satz 1 und 2 WEG 2002:** „Der Wohnungseigentümer ist zu Änderungen (einschließlich
  Widmungsänderungen) an seinem Wohnungseigentumsobjekt auf seine Kosten berechtigt. Die Änderungen
  bedürfen der Zustimmung aller anderen Wohnungseigentümer, sofern die Beeinträchtigung schutzwürdiger
  Interessen anderer Wohnungseigentümer möglich ist.“
* **§ 16 Abs 2 Satz 3 Z 1 und 2 WEG 2002:** „Unter den folgenden Voraussetzungen darf eine Zustimmung
  nicht verweigert und kann eine nicht erteilte Zustimmung gerichtlich ersetzt werden: 1. Die
  Änderung darf weder eine Schädigung des Hauses noch eine Beeinträchtigung schutzwürdiger Interessen der
  anderen Wohnungseigentümer, besonders auch keine Beeinträchtigung der äußeren Erscheinung des Hauses,
  noch eine Gefahr für die Sicherheit von Personen, des Hauses oder von anderen Sachen zur Folge haben. 2.
  Werden für eine solche Änderung auch allgemeine Teile der Liegenschaft in Anspruch genommen, so muss die
  Änderung überdies entweder der Übung des Verkehrs entsprechen oder einem wichtigen Interesse des
  Wohnungseigentümers dienen.“
* **§ 16 Abs 2 Z 2 zweiter und dritter Satz WEG 2002 (Auszug):** „Für die Einbeziehung oder den Einbau
  einer Wasserentnahmestelle oder eines Klosetts in das Innere des Wohnungseigentumsobjekts, für die
  Errichtung von Strom-, Gas-, Wasser- oder Fernsprechleitungen, Beheizungsanlagen und ähnlichen
  Einrichtungen sowie für die barrierefreie Ausgestaltung eines Wohnungseigentumsobjekts oder von
  allgemeinen Teilen der Liegenschaft darf aus diesem Grund die Zustimmung jedenfalls nicht verweigert
  werden; das Gleiche gilt für die Anbringung einer Vorrichtung zum Langsamladen eines elektrisch
  betriebenen Fahrzeugs, einer Photovoltaikanlage am Balkon oder an der Terrasse zur Versorgung des
  Wohnungseigentumsobjekts sowie von nach dem Stand der Technik notwendigen Einrichtungen für den
  Rundfunkempfang und den Empfang digitaler Dienstleistungen, sofern der Anschluss an eine bestehende
  Einrichtung nicht möglich oder nicht zumutbar ist.“
* **§ 16 Abs 2 Z 3 WEG 2002:** „Werden für eine solche Änderung auch Wohnungseigentums- oder
  Zubehörobjekte anderer Wohnungseigentümer in Anspruch genommen, so muss überdies der betroffene
  Wohnungseigentümer der Änderung nur zustimmen, wenn sie keine wesentliche und dauernde Beeinträchtigung
  seines Wohnungseigentums zur Folge hat und sie ihm bei billiger Abwägung aller Interessen zumutbar ist.
  Der Wohnungseigentümer, der die Änderung durchführt, hat den beeinträchtigten Wohnungseigentümer
  angemessen zu entschädigen.“
* **§ 16 Abs 5 WEG 2002:** „In den Fällen der barrierefreien Ausgestaltung eines Wohnungseigentumsobjekts
  oder von allgemeinen Teilen der Liegenschaft, der Anbringung einer Vorrichtung zum Langsamladen eines
  elektrisch betriebenen Fahrzeugs, der Anbringung einer Solaranlage an einem als Reihenhaus oder
  Einzelgebäude errichteten Wohnungseigentumsobjekt, der Anbringung einer steckerfertigen
  Photovoltaik-Kleinsterzeugungsanlage am Balkon oder an der Terrasse, der Anbringung von sich in das
  Erscheinungsbild des Hauses harmonisch einfügenden Vorrichtungen zur Beschattung eines
  Wohnungseigentumsobjekts sowie des Einbaus von einbruchsicheren Türen gilt die Zustimmung eines
  Wohnungseigentümers als erteilt, wenn er von der geplanten Änderung durch Übersendung auf die in § 24
  Abs. 5 bestimmte Weise verständigt worden ist und der Änderung nicht innerhalb von zwei Monaten nach
  Zugang der Verständigung widerspricht. In der Verständigung muss die geplante Änderung klar und
  verständlich beschrieben und müssen die Rechtsfolgen des Unterbleibens eines Widerspruchs genannt
  werden. Ein Widerspruch muss dem die Änderung anstrebenden Wohnungseigentümer auf Papier oder in
  dauerhaft speicherbarer elektronischer Form übermittelt werden. Eine wesentliche und dauernde
  Beeinträchtigung seines Wohnungseigentums- oder Zubehörobjekts muss ein Wohnungseigentümer allerdings
  auch dann nicht dulden, wenn er einen Widerspruch unterlassen hat.“
* **§ 16 Abs 6 WEG 2002:** „Hat eine Änderung, für die auch allgemeine Teile der Liegenschaft in Anspruch
  genommen wurden (Abs. 2 Z 2), im Weiteren höhere Kosten für die Erhaltung dieser allgemeinen Teile zur
  Folge, so hat der Wohnungseigentümer die durch seine Änderung verursachten Mehrkosten zu tragen.“
* **§ 16 Abs 8 WEG 2002:** „Ein Wohnungseigentümer, der in seiner Garage oder an seinem Abstellplatz für
  ein Kraftfahrzeug eine einzelne Vorrichtung zum Laden eines elektrisch betriebenen Fahrzeugs angebracht
  hat, muss deren Nutzung nach Inbetriebnahme einer gemeinsamen Elektro-Ladeanlage unterlassen, wenn die
  Eigentümergemeinschaft dies auf Grundlage eines darüber gefassten Beschlusses von ihm verlangt und die
  elektrische Versorgung der Liegenschaft durch eine Beteiligung an der gemeinsamen Anlage besser genützt
  werden kann als durch die weitere Nutzung der Einzelladestation; diese Unterlassungspflicht tritt aber
  frühestens fünf Jahre nach Errichtung der Einzelladestation ein.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WEG §16"` (Justiz). Zu den Ladestationen und zur Zustimmungsfiktion nach
der Fassung von 2024 fand sich kein Rechtssatz; zitiert wird nur, was zur Grundregel des Abs 2 im
Wortlaut steht.
* **RS0083236** (ECLI:AT:OGH0002:1984:RS0083236, zuletzt 2026, zu WEG 1975 § 13 Abs 2 Z 1 und WEG 2002 §
  16 Abs 2): „Nicht jede Beeinträchtigung von Interessen der Miteigentümer steht der Änderung entgegen,
  sondern nur eine wesentliche Beeinträchtigung, die die Interessen der anderen Miteigentümer am
  Unterbleiben der Änderung so schutzwürdig erscheinen lässt, dass das Verfügungsrecht des
  Wohnungseigentümers über Änderung der im Wohnungseigentum stehenden Räumlichkeit hat zurückzustehen.“
  Das Modell macht daraus den Parameter `keineSchaedigung` (keine Schädigung und keine schutzwürdige
  Beeinträchtigung); wann sie vorliegt, bleibt Wertung.

## Befunde

* **Wallbox ohne Widerspruch gilt als zugestimmt (`wallbox_fiktion`):** Wer eine Vorrichtung zum
  Langsamladen anbringen will, schickt jedem anderen Wohnungseigentümer eine Verständigung mit klarer
  Beschreibung und dem Hinweis auf die Rechtsfolge. Widerspricht jemand nicht binnen zwei Monaten nach
  Zugang, gilt seine Zustimmung als erteilt. Fehlt der Hinweis oder die Übersendung, beginnt die Frist
  nicht (`verstaendigung_mangel`).
* **Der Widerspruch muss rechtzeitig und in Form kommen (`widerspruch_zu_spaet`):** Ein Widerspruch nach
  zwei Monaten oder ein mündlicher Widerspruch hindert die Fiktion nicht.
* **Auch ohne Widerspruch nicht jede Beeinträchtigung (`fiktion_wirkt_nicht_gegen_wesentliche`):** Eine
  wesentliche und dauernde Beeinträchtigung des eigenen Wohnungseigentums- oder Zubehörobjekts muss
  niemand dulden. Das Modell gibt die Fiktion deshalb nur als „Zustimmung gilt“ wieder, aber nicht als
  „darf bauen“ (`ausgang`).
* **Nur Langsamladen, nicht Schnellladen (`schnellladen_keine_fiktion`):** Die Fiktion und die
  Vorzugsregel des Abs 2 Z 2 betreffen „Langsamladen“; eine Vorrichtung zum Schnellladen hat sie nicht.
  Was „Langsamladen“ ist, sagt der Wortlaut nicht; das Modell nimmt es als Parameter `langsam`.
* **Ohne Fiktion bleibt das Gericht (`wallbox_ersetzbar`):** Widerspricht jemand, braucht die Änderung
  die Zustimmung; das Gericht kann sie ersetzen, wenn die Änderung weder schädigt noch Interessen
  beeinträchtigt, sie der Übung des Verkehrs entspricht, einem wichtigen Interesse dient oder (hier) zum
  Langsamladen ohnehin „jedenfalls“ nicht verweigert werden darf.
* **Mehrkosten trägt der Änderer, nur bei allgemeinen Teilen (`mehrkosten_nur_bei_allgemeinen_teilen`).**
* **Fünf Jahre Schutz für die Einzelladestation (`einzelladestation_fuenf_jahre`):** Vor Ablauf von fünf
  Jahren nach Errichtung muss niemand seine Einzelladestation zugunsten einer gemeinsamen Ladeanlage
  aufgeben, auch wenn ein Beschluss gefasst ist und die gemeinsame Anlage läuft.

## Wertungen (AP 177)

Die Wertungen „Beeinträchtigung schutzwürdiger Interessen möglich“ (`beeintraechtigungMoeglich`, Abs 2 Satz 2), „keine Schädigung
und keine Beeinträchtigung schutzwürdiger Interessen“ (`keineSchaedigung`, Abs 2 Satz 3 Z 1), „wesentliche und dauernde
Beeinträchtigung“ (`wesentlichUndDauernd`, Abs 2 Z 3), „zumutbar“ (`zumutbar`, Abs 2 Z 3: dem Betroffenen bei billiger Abwägung
aller Interessen zumutbar) und „klar und verständlich beschrieben“ (`beschreibungKlar`, Abs 5 Satz 2) sind vom Typ
`Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`), früher `Bool := true` beziehungsweise `Bool := false`. Die Voreinstellung ist
jeweils `offen`, nie `ja` oder `nein`: Wer sie nicht angibt, hat sie nicht entschieden. `ersetzbarW` rechnet die Ersetzbarkeit nach
Kleene (`ja`, `nein`, `offen`); eine Bool-Funktion „ersetzbar“ gibt es nicht mehr, weil `false` bei offener Wertung wie „nicht
ersetzbar“ gelesen würde. Ebenso rechnet `zustimmungGiltW` die Zustimmung eines Miteigentümers nach Kleene (vor Ablauf der
Zweimonatsfrist ergibt `verstaendigungOffen` bereits `nein`, weil die Fiktion dann bei keiner Entscheidung von `beschreibungKlar`
greift; erst nach Fristablauf `offen`). `zustimmung` hat die Offen-Ausgänge `Zustimmung.erforderlichkeitOffen` (bei offenem
`beeintraechtigungMoeglich`) und `erforderlichErsetzungOffen` (bei `beeintraechtigungMoeglich = ja` und offenem `keineSchaedigung`,
`wesentlichUndDauernd` oder `zumutbar`); `fiktion` hat `verstaendigungOffen` (bei offenem `beschreibungKlar`); `ausgang` hat
`Ausgang.erforderlichkeitOffen`, `fiktionOffen` (nach Ablauf der Frist) und `ersetzungOffen`. Steht schon bei offenen Wertungen ein
bestimmtes Ergebnis fest, bleibt es bei jeder Verfeinerung der offenen Wertungen gleich (`ersetzbarW_bestimmt_bleibt`,
`ersetzbarW_bleibt`, `zustimmung_bestimmt_bleibt`, `fiktion_bestimmt_bleibt`, `ausgang_bestimmt_bleibt`).
Auch das wichtige Interesse (`wichtigesInteresse`, Abs 2 Z 2) ist seit AP 209c eine `Wertung` mit Voreinstellung `offen`
(früher `Bool := false`); `z2Wertung` verknüpft es nach Kleene („oder“) mit der Tatsachenseite von Z 2 (keine allgemeinen Teile,
Übung des Verkehrs, „jedenfalls“-Änderung): Steht die Tatsachenseite fest, ist Z 2 erfüllt, auch bei offenem wichtigem
Interesse (`wichtiges_interesse_offen`); wo das wichtige Interesse entschieden ist, rechnet alles wie bisher (`z2Wertung_wie_bisher`).
Seit AP 209c Gruppe 7 sind auch „entspricht der Übung des Verkehrs“ (`uebungDesVerkehrs`, Abs 2 Z 2, unbestimmter
Rechtsbegriff) und „Anschluss an eine bestehende Einrichtung nicht zumutbar“ (neues Feld `anschlussUnzumutbar`, Abs 2 Z 2 Satz 2
zum Rundfunkempfang) Wertungen mit Voreinstellung `offen` (`uebungDesVerkehrs` früher `Bool := false`). Das frühere Feld
`anschlussUnmoeglich` vermengte die Tatsache („nicht möglich“) mit der Wertung („nicht zumutbar“); die Zumutbarkeit ist das neue
Feld `anschlussUnzumutbar` (Tat- und Rechtsfrage getrennt). Die Tatsache selbst (technische Unmöglichkeit, nur für den Rundfunkempfang
von Belang) war bis Gruppe 7 `Bool := false`, ohne Angabe also still „technisch möglich“ (Issue #853). Seit AP 209c Gruppe 8 ist sie
**Pflichtangabe der Art**: `Art.rundfunkEmpfang (anschlussUnmoeglich : Bool)`. Wer den Rundfunkempfang wählt, muss die technische
Möglichkeit angeben; für alle anderen Arten gibt es die Frage nicht (`Art.istRundfunk`, `jedenfallsNichtVerweigerbar` hat nur noch
die Art als Parameter). Die Entscheidung, die Tatsache nicht dreiwertig zu führen: die technische Möglichkeit ist keine Wertung, und
der Aufrufer kennt sie. `z2Wertung` ist ein Kleene-„oder“ der Tatsachenseite und der drei Wertungen
`uebungDesVerkehrs`, `wichtigesInteresse` und (nur beim Rundfunkempfang) `anschlussUnzumutbar`; jede kommt genau einmal vor.
Damit ist `ersetzbarW` ein read-once-Ausdruck von sechs Wertungen und exakt (`ersetzbarW_monoton_exakt`, Issue #807): Die
Ersetzbarkeit ist genau dann offen, wenn zwei Verfeinerungen der Wertungen verschieden ausgehen (`Verfeinerbar`-Instanz auf
`Aenderung`). Bei entschiedenen Wertungen rechnet `z2Wertung` wie die frühere Bool-Fassung (`z2Wertung_wie_bisher`). Die übrigen
Felder von `Aenderung` bleiben `Bool` mit Voreinstellung `false` (`allgemeineTeile` und `fremdeObjekte` als Tatsachen,
konservativ gegen Ersetzbarkeit; Folgekandidaten). Bei `Verstaendigung` bleiben die Verfahrenstatsachen
`uebersandt` und `rechtsfolgenGenannt` `Bool := true` (ohne gegenteilige Angabe in Richtung `zustimmungFingiert`), bei `Widerspruch`
bleibt `formgerecht` `Bool := true` (konservativ gegen `zustimmungFingiert`).

## Nicht modelliert

* Alle anderen Änderungen im Einzelnen: die Frage, ob eine Beeinträchtigung „möglich“, „schutzwürdig“,
  „wesentlich und dauernd“ oder „zumutbar“ ist, die Übung des Verkehrs und das wichtige Interesse
  (Parameter), die angemessene Entschädigung (Abs 2 Z 3 Satz 2), die behördliche Mitwirkung (Abs 3),
  Änderungen im Bestand aneinandergrenzender Objekte und Zubehörobjekte (Abs 4), Wartung und Betreten
  (Abs 7) und die Rechtsfolgen bei eigenmächtiger Änderung.
* Das Verfahren der Ersetzung der Zustimmung (außerstreitig, § 52 Abs 1 Z 2) und ob die Zustimmung
  nach Abs 2 Satz 3 vor dem Bau eingeholt oder ersetzt sein muss.
* Die Vorrangregel der gemeinsamen Ladeanlage (Abs 8) im Einzelnen (Inbetriebnahme, „besser genützt“ als
  Parameter), die Kostenverteilung der gemeinsamen Anlage (§ 32), die Förderungen.
* Die Rechnung von Fristen mit Feiertagen und die Frage, ob die Übermittlung des Widerspruchs oder
  der Zugang beim Änderer entscheidet (das Modell nimmt den Tag der Übermittlung; der Wortlaut sagt nur,
  der Widerspruch müsse in bestimmter Form „übermittelt“ werden).
* Die Zugangsregeln der Verständigung (§ 24 Abs 5: Anschrift, Zustellanschrift; `uebersandt` ist ein
  Parameter) und die steckerfertigen Anlagen im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WEG.Aenderung

open Frist

/-! ## Arten der Änderung -/

/-- Die Arten von Änderungen, an die § 16 Abs 2 Z 2 und Abs 5 besondere Rechtsfolgen knüpft. -/
inductive Art where
  /-- Barrierefreie Ausgestaltung eines Wohnungseigentumsobjekts oder allgemeiner Teile
      (Abs 2 Z 2, Abs 5). -/
  | barrierefrei
  /-- Strom-, Gas-, Wasser-, Fernsprechleitungen, Beheizungsanlagen und ähnliche Einrichtungen,
      Wasserentnahmestelle oder Klosett (Abs 2 Z 2). -/
  | leitungenOderHeizung
  /-- Ladestation für ein Elektrofahrzeug. `langsam`: Es ist eine Vorrichtung zum Langsamladen
      (Abs 2 Z 2, Abs 5); ob das auf eine Wallbox zutrifft, sagt der Wortlaut nicht. -/
  | ladestation (langsam : Bool)
  /-- Photovoltaikanlage am Balkon oder an der Terrasse zur Versorgung des Wohnungseigentumsobjekts
      (Abs 2 Z 2). -/
  | pvAnlageBalkon
  /-- Einrichtungen für Rundfunkempfang und digitale Dienstleistungen (Abs 2 Z 2). `anschlussUnmoeglich`: Der Anschluss an
      eine bestehende Einrichtung ist technisch nicht möglich (Tatsache; seit AP 209c Gruppe 8, Issue #853, **Pflichtangabe**
      der Art, früher das Feld `Aenderung.anschlussUnmoeglich : Bool := false`, das ohne Angabe still „technisch möglich“
      lieferte; für andere Arten gibt es die Tatsache nicht). **Lesart:** Das Modell bezieht den Satzteil „sofern der Anschluss an
      eine bestehende Einrichtung nicht möglich oder nicht zumutbar ist“ nur auf den Rundfunkempfang. Der Wortlaut lässt auch zu, ihn
      auf das Langsamladen und die Photovoltaikanlage zu beziehen; die Erläuterungen zum Ministerialentwurf (134/ME XXVII. GP)
      nennen ihn ausdrücklich bei der Ladevorrichtung. Das ist hier nicht entschieden (offene Frage). -/
  | rundfunkEmpfang (anschlussUnmoeglich : Bool)
  /-- Solaranlage an einem Reihenhaus oder Einzelgebäude (Abs 5). -/
  | solaranlageReihenhaus
  /-- Steckerfertige Photovoltaik-Kleinsterzeugungsanlage am Balkon oder an der Terrasse (Abs 5). -/
  | pvSteckerfertig
  /-- Sich harmonisch einfügende Vorrichtungen zur Beschattung (Abs 5). -/
  | beschattung
  /-- Einbruchsichere Türen (Abs 5). -/
  | einbruchsichereTuer
  /-- Jede andere Änderung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 16 Abs 5: Für diese Änderungen gilt die Zustimmungsfiktion. Das Schnellladen ist nicht
    dabei. -/
def fiktionsfaehig : Art → Bool
  | .barrierefrei => true
  | .ladestation langsam => langsam
  | .solaranlageReihenhaus => true
  | .pvSteckerfertig => true
  | .beschattung => true
  | .einbruchsichereTuer => true
  | _ => false

/-- Die Art ist der Rundfunkempfang (Abs 2 Z 2 Satz 2), gleichgültig, ob der Anschluss möglich ist. -/
def Art.istRundfunk : Art → Bool
  | .rundfunkEmpfang _ => true
  | _ => false

/-- § 16 Abs 2 Z 2 Satz 2: Für diese Änderungen darf die Zustimmung wegen der Inanspruchnahme
    allgemeiner Teile „jedenfalls“ nicht verweigert werden. Beim Rundfunkempfang nur, wenn der Anschluss
    an eine bestehende Einrichtung nicht möglich (`anschlussUnmoeglich` der Art, Tatsache) oder nicht zumutbar ist; die
    Unzumutbarkeit (Wertung, `Aenderung.anschlussUnzumutbar`) steht nicht in dieser Bool-Funktion, sondern in `z2Wertung`.
    Die steckerfertige Kleinsterzeugungsanlage am Balkon ist eine Photovoltaikanlage am Balkon im Sinn
    des Satzes; das ist Anwendung (Lehre), der Wortlaut nennt sie in Abs 2 nicht eigens. -/
def jedenfallsNichtVerweigerbar (a : Art) : Bool :=
  match a with
  | .barrierefrei => true
  | .leitungenOderHeizung => true
  | .ladestation langsam => langsam
  | .pvAnlageBalkon => true
  | .pvSteckerfertig => true
  | .rundfunkEmpfang anschlussUnmoeglich => anschlussUnmoeglich
  | _ => false

/-! ## Zustimmung (Abs 2) -/

/-- Eine geplante Änderung. Die Wertungen sind Parameter. `beeintraechtigungMoeglich`, `keineSchaedigung`,
    `uebungDesVerkehrs`, `wichtigesInteresse`, `anschlussUnzumutbar`, `wesentlichUndDauernd` und `zumutbar` sind vom Typ
    `Grundlagen.Wertung.Wertung` mit Voreinstellung `offen` (nicht entschieden; früher `Bool := true` beziehungsweise
    `Bool := false`). -/
structure Aenderung where
  art : Art
  /-- Abs 2 Satz 2: Eine Beeinträchtigung schutzwürdiger Interessen anderer Wohnungseigentümer ist
      möglich (Wertung; Voreinstellung `offen`, nicht entschieden). -/
  beeintraechtigungMoeglich : Grundlagen.Wertung.Wertung := .offen
  /-- Abs 2 Satz 3 Z 1: Keine Schädigung des Hauses, keine Beeinträchtigung schutzwürdiger Interessen
      (auch der äußeren Erscheinung), keine Gefahr für Personen oder Sachen (Wertung; Voreinstellung
      `offen`, nicht entschieden). -/
  keineSchaedigung : Grundlagen.Wertung.Wertung := .offen
  /-- Abs 2 Satz 3 Z 2: Allgemeine Teile der Liegenschaft werden in Anspruch genommen. -/
  allgemeineTeile : Bool := false
  /-- Z 2: Die Änderung entspricht der Übung des Verkehrs (unbestimmter Rechtsbegriff, Wertung; Voreinstellung `offen`, nicht
      entschieden; seit AP 209c Gruppe 7 `Wertung`, früher `Bool := false`; zählt nur bei allgemeinen Teilen). -/
  uebungDesVerkehrs : Grundlagen.Wertung.Wertung := .offen
  /-- Z 2: Die Änderung dient einem wichtigen Interesse des Wohnungseigentümers (unbestimmter Rechtsbegriff, Wertung;
      Voreinstellung `offen`, nicht entschieden; seit AP 209c `Wertung`, früher `Bool := false`; zählt nur bei
      allgemeinen Teilen). -/
  wichtigesInteresse : Grundlagen.Wertung.Wertung := .offen
  /-- Z 2 (Rundfunk): Der Anschluss an eine bestehende Einrichtung ist nicht zumutbar (unbestimmter Rechtsbegriff, Wertung;
      Voreinstellung `offen`, nicht entschieden; zählt nur beim Rundfunkempfang; neu seit AP 209c Gruppe 7, früher mit dem Feld
      `anschlussUnmoeglich` vermengt). -/
  anschlussUnzumutbar : Grundlagen.Wertung.Wertung := .offen
  /-- Z 3: Wohnungseigentums- oder Zubehörobjekte anderer Wohnungseigentümer werden in Anspruch
      genommen. -/
  fremdeObjekte : Bool := false
  /-- Z 3: Die Änderung beeinträchtigt das Wohnungseigentum des Betroffenen wesentlich und dauernd
      (Wertung; Voreinstellung `offen`, nicht entschieden; zählt nur bei fremden Objekten). -/
  wesentlichUndDauernd : Grundlagen.Wertung.Wertung := .offen
  /-- Z 3: Die Änderung ist dem Betroffenen bei billiger Abwägung aller Interessen zumutbar (Wertung; Voreinstellung `offen`,
      nicht entschieden; zählt nur bei fremden Objekten). -/
  zumutbar : Grundlagen.Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- Verfeinerung einer `Aenderung`: alle Tatsachenfelder stimmen überein, und jede der sieben Wertungen
    (`beeintraechtigungMoeglich`, `keineSchaedigung`, `uebungDesVerkehrs`, `wichtigesInteresse`, `wesentlichUndDauernd`,
    `zumutbar`, `anschlussUnzumutbar`) wird im Sinn von
    `Grundlagen.Wertung.Wertung.Verfeinert` verfeinert. -/
def Aenderung.Verfeinert (a a' : Aenderung) : Prop :=
  a.art = a'.art ∧
  a.allgemeineTeile = a'.allgemeineTeile ∧
  Grundlagen.Wertung.Wertung.Verfeinert a.uebungDesVerkehrs a'.uebungDesVerkehrs ∧
  Grundlagen.Wertung.Wertung.Verfeinert a.wichtigesInteresse a'.wichtigesInteresse ∧
  a.fremdeObjekte = a'.fremdeObjekte ∧
  Grundlagen.Wertung.Wertung.Verfeinert a.beeintraechtigungMoeglich a'.beeintraechtigungMoeglich ∧
  Grundlagen.Wertung.Wertung.Verfeinert a.keineSchaedigung a'.keineSchaedigung ∧
  Grundlagen.Wertung.Wertung.Verfeinert a.wesentlichUndDauernd a'.wesentlichUndDauernd ∧
  Grundlagen.Wertung.Wertung.Verfeinert a.zumutbar a'.zumutbar ∧
  Grundlagen.Wertung.Wertung.Verfeinert a.anschlussUnzumutbar a'.anschlussUnzumutbar

/-- Z 2, Rundfunkzweig: Beim Rundfunkempfang zählt die Unzumutbarkeit des Anschlusses an eine bestehende Einrichtung
    (Wertung `anschlussUnzumutbar`), sonst nichts (`nein`). -/
def Aenderung.rundfunkZweig (a : Aenderung) : Grundlagen.Wertung.Wertung :=
  if a.art.istRundfunk then a.anschlussUnzumutbar else .nein

/-- Z 2 als Wertung: Kleene-„oder“ aus der Tatsachenseite (ohne allgemeine Teile oder eine der „jedenfalls“-Änderungen: `ja`)
    und den drei Wertungen `uebungDesVerkehrs`, `wichtigesInteresse` und (beim Rundfunkempfang) `anschlussUnzumutbar`. Steht die
    Tatsachenseite fest (`ja`), ist Z 2 `ja`, auch bei offenen Wertungen („feststehend schlägt offen“); sonst ist Z 2 `ja`, wenn
    eine der Wertungen `ja` ist, `nein`, wenn alle `nein` sind, und sonst `offen`. -/
def z2Wertung (a : Aenderung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder
    (Grundlagen.Wertung.Wertung.ofBool (!a.allgemeineTeile || jedenfallsNichtVerweigerbar a.art))
    (Grundlagen.Wertung.Wertung.oder a.uebungDesVerkehrs
      (Grundlagen.Wertung.Wertung.oder a.wichtigesInteresse a.rundfunkZweig))

/-- **Satz (Verhalten wie bisher, AP 209c):** Sind Übung des Verkehrs, wichtiges Interesse und Zumutbarkeit des Anschlusses
    entschieden, rechnet `z2Wertung` wie die frühere Bool-Fassung (`!allgemeineTeile || uebungDesVerkehrs || wichtigesInteresse ||
    jedenfalls`, mit `ja` als `true` und dem früher vermengten Feld `anschlussUnmoeglich` als „unmöglich oder unzumutbar“; seit
    Gruppe 8 steht die Unmöglichkeit in der Art `rundfunkEmpfang`, die Unzumutbarkeit zählt nur dort). Nur
    bei `offen` kommt etwas Neues dazu: Z 2 ist dann `offen`, außer die Tatsachenseite oder eine entschiedene Wertung steht
    auf `ja` fest. -/
theorem z2Wertung_wie_bisher (a : Aenderung) (h : a.wichtigesInteresse ≠ .offen) (hu : a.uebungDesVerkehrs ≠ .offen)
    (hz : a.anschlussUnzumutbar ≠ .offen) :
    z2Wertung a = Grundlagen.Wertung.Wertung.ofBool
      (!a.allgemeineTeile || decide (a.uebungDesVerkehrs = .ja) || decide (a.wichtigesInteresse = .ja) ||
        (jedenfallsNichtVerweigerbar a.art || (a.art.istRundfunk && decide (a.anschlussUnzumutbar = .ja)))) := by
  unfold z2Wertung Aenderung.rundfunkZweig
  have hw : a.wichtigesInteresse = .ja ∨ a.wichtigesInteresse = .nein := by
    cases hx : a.wichtigesInteresse <;> simp_all
  have hu' : a.uebungDesVerkehrs = .ja ∨ a.uebungDesVerkehrs = .nein := by
    cases hx : a.uebungDesVerkehrs <;> simp_all
  have hz' : a.anschlussUnzumutbar = .ja ∨ a.anschlussUnzumutbar = .nein := by
    cases hx : a.anschlussUnzumutbar <;> simp_all
  generalize jedenfallsNichtVerweigerbar a.art = j
  generalize a.art.istRundfunk = r
  rcases hw with hw | hw <;> rcases hu' with hu' | hu' <;> rcases hz' with hz' | hz' <;>
    cases a.allgemeineTeile <;> cases j <;> cases r <;>
    simp [hw, hu', hz', Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.ofBool]

/-- Z 3 als Wertung: ohne fremde Objekte `ja`; sonst Kleene-„und“ aus `nicht wesentlichUndDauernd` und
    `zumutbar` (§ 16 Abs 2 Z 3: keine wesentliche und dauernde Beeinträchtigung und bei billiger Abwägung
    aller Interessen zumutbar). -/
def z3Wertung (a : Aenderung) : Grundlagen.Wertung.Wertung :=
  if a.fremdeObjekte then
    Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.nicht a.wesentlichUndDauernd) a.zumutbar
  else .ja

/-- § 16 Abs 2 Satz 3: Die Zustimmung darf nicht verweigert werden und kann gerichtlich ersetzt werden,
    wenn Z 1 (keine Schädigung), Z 2 (bei allgemeinen Teilen: Übung des Verkehrs, wichtiges Interesse
    oder eine der „jedenfalls“-Änderungen) und Z 3 (bei fremden Objekten: nicht wesentlich und dauernd
    beeinträchtigend und zumutbar) erfüllt sind.

    **Ehrlicher Ergebnistyp (AP 177):** Die Ersetzbarkeit der Zustimmung als `Wertung`: Kleene-„und“ aus
    Z 1 (`keineSchaedigung`), Z 2 (`z2Wertung`) und Z 3 (`z3Wertung` mit `wesentlichUndDauernd` und
    `zumutbar`). `offen` heißt: keine Voraussetzung ist verneint, aber mindestens eine der Wertungen
    `keineSchaedigung`, `wesentlichUndDauernd` oder `zumutbar` (letztere beide bei fremden Objekten) ist
    nicht entschieden. -/
def ersetzbarW (a : Aenderung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und a.keineSchaedigung
    (Grundlagen.Wertung.Wertung.und (z2Wertung a) (z3Wertung a))

/-- **Satz (Monotonie von `ersetzbarW`):** Verfeinert `a'` die offenen Wertungen von `a`, so verfeinert
    `ersetzbarW a'` das Ergebnis `ersetzbarW a`. -/
theorem ersetzbarW_mono {a a' : Aenderung} (hv : a.Verfeinert a') :
    Grundlagen.Wertung.Wertung.Verfeinert (ersetzbarW a) (ersetzbarW a') := by
  rcases hv with ⟨hart, hallg, hueb, hwich, hfremd, _, hks, hwes, hzum, hunz⟩
  unfold ersetzbarW
  apply Grundlagen.Wertung.Wertung.und_mono hks
  apply Grundlagen.Wertung.Wertung.und_mono
  · unfold z2Wertung Aenderung.rundfunkZweig
    simp only [hart, hallg]
    exact Grundlagen.Wertung.Wertung.oder_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
      (Grundlagen.Wertung.Wertung.oder_mono hueb
        (Grundlagen.Wertung.Wertung.oder_mono hwich (by split <;> first | exact hunz | exact Grundlagen.Wertung.Wertung.verfeinert_refl _)))
  · unfold z3Wertung
    simp only [hfremd]
    split
    · exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.nicht_mono hwes) hzum
    · exact Grundlagen.Wertung.Wertung.verfeinert_refl _

/-- **Satz (bestimmt bleibt bestimmt):** Steht `ersetzbarW a` schon bei offenen Wertungen fest (`ja` oder
    `nein`), so bleibt das Ergebnis bei jeder Verfeinerung `a'` gleich. -/
theorem ersetzbarW_bestimmt_bleibt {a a' : Aenderung} (hv : a.Verfeinert a') (hb : ersetzbarW a ≠ .offen) :
    ersetzbarW a' = ersetzbarW a :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (ersetzbarW_mono hv) hb).symm

/-- **Satz (bestimmt bleibt bestimmt, `zumutbar`):** Steht die Ersetzbarkeit schon bei offener Wertung `zumutbar` fest (`ja` oder `nein`), so
    bleibt es bei jeder Entscheidung der Wertung dabei. Die Wertung muss dann nicht entschieden werden. -/
theorem ersetzbarW_bleibt (a : Aenderung) (w : Grundlagen.Wertung.Wertung) (h : a.zumutbar = .offen)
    (hb : ersetzbarW a ≠ .offen) : ersetzbarW { a with zumutbar := w } = ersetzbarW a :=
  ersetzbarW_bestimmt_bleibt
    ⟨rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      by rw [h]; exact Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ hb

/-- Brauchen die anderen Wohnungseigentümer zuzustimmen? -/
inductive Zustimmung where
  /-- Abs 2 Satz 2: Eine Beeinträchtigung schutzwürdiger Interessen ist nicht möglich; die Änderung
      bedarf keiner Zustimmung. -/
  | nichtErforderlich
  /-- Die Zustimmung aller anderen ist nötig, darf aber nicht verweigert werden und kann gerichtlich
      ersetzt werden (Abs 2 Satz 3). -/
  | erforderlichErsetzbar
  /-- Die Zustimmung aller anderen ist nötig, und eine Verweigerung ist nicht ausgeschlossen. -/
  | erforderlichVerweigerbar
  /-- Die Zustimmung aller anderen ist nötig (`beeintraechtigungMoeglich = ja`), keine Voraussetzung der
      Z 1 bis Z 3 ist verneint, aber mindestens eine Wertung (`keineSchaedigung`, `wesentlichUndDauernd`
      oder `zumutbar` bei fremden Objekten) ist `offen` (AP 177). -/
  | erforderlichErsetzungOffen
  /-- Ob eine Beeinträchtigung schutzwürdiger Interessen möglich ist (`beeintraechtigungMoeglich`, Abs 2
      Satz 2), ist nicht entschieden (`offen`); damit steht nicht fest, ob eine Zustimmung überhaupt nötig
      ist (AP 177). -/
  | erforderlichkeitOffen
  deriving DecidableEq, Repr

/-- § 16 Abs 2 Satz 2 und 3. Bei `beeintraechtigungMoeglich = offen` liefert die Prüfung
    `Zustimmung.erforderlichkeitOffen`; bei `ja` und offenem `ersetzbarW` liefert sie
    `erforderlichErsetzungOffen`. -/
def zustimmung (a : Aenderung) : Zustimmung :=
  match a.beeintraechtigungMoeglich with
  | .nein => .nichtErforderlich
  | .offen => .erforderlichkeitOffen
  | .ja => match ersetzbarW a with
    | .ja => .erforderlichErsetzbar
    | .nein => .erforderlichVerweigerbar
    | .offen => .erforderlichErsetzungOffen

/-- **Satz (bestimmt bleibt bestimmt, `zustimmung`):** Ist `zustimmung a` weder
    `Zustimmung.erforderlichkeitOffen` noch `erforderlichErsetzungOffen`, so bleibt der Ausgang bei jeder
    Verfeinerung `a'` gleich. -/
theorem zustimmung_bestimmt_bleibt {a a' : Aenderung} (hv : a.Verfeinert a')
    (h1 : zustimmung a ≠ .erforderlichkeitOffen) (h2 : zustimmung a ≠ .erforderlichErsetzungOffen) :
    zustimmung a' = zustimmung a := by
  have hm := ersetzbarW_mono hv
  rcases hv with ⟨_, _, _, _, _, hbm, _, _, _, _⟩
  cases hbm0 : a.beeintraechtigungMoeglich with
  | offen =>
    exfalso; apply h1; simp [zustimmung, hbm0]
  | nein =>
    have hbm' : a'.beeintraechtigungMoeglich = .nein :=
      (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hbm0] using hbm) (by decide)).symm
    simp [zustimmung, hbm0, hbm']
  | ja =>
    have hbm' : a'.beeintraechtigungMoeglich = .ja :=
      (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hbm0] using hbm) (by decide)).symm
    cases he : ersetzbarW a with
    | offen =>
      exfalso; apply h2; simp [zustimmung, hbm0, he]
    | ja =>
      have he' : ersetzbarW a' = .ja :=
        (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [he] using hm) (by decide)).symm
      simp [zustimmung, hbm0, hbm', he, he']
    | nein =>
      have he' : ersetzbarW a' = .nein :=
        (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [he] using hm) (by decide)).symm
      simp [zustimmung, hbm0, hbm', he, he']

/-- Eine Ladestation für ein Elektrofahrzeug an einem Abstellplatz, die allgemeine Teile (Leitung durch
    die Garage) in Anspruch nimmt, schädigt nichts (`keineSchaedigung := ja`), eine Beeinträchtigung
    schutzwürdiger Interessen ist möglich (`beeintraechtigungMoeglich := ja`): Wenn sie zum Langsamladen
    ist, ist die Zustimmung ersetzbar. Ist sie zum Schnellladen und weder üblich noch wichtig, nicht (auch
    bei offener Schädigungswertung). Ist keine Beeinträchtigung möglich (`beeintraechtigungMoeglich := nein`),
    bedarf die Änderung keiner Zustimmung. -/
theorem wallbox_ersetzbar :
    zustimmung { art := .ladestation true, allgemeineTeile := true,
                 beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja } = .erforderlichErsetzbar ∧
    zustimmung { art := .ladestation false, allgemeineTeile := true, uebungDesVerkehrs := .nein, wichtigesInteresse := .nein,
                 beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja } = .erforderlichVerweigerbar ∧
    zustimmung { art := .ladestation false, allgemeineTeile := true, uebungDesVerkehrs := .nein, wichtigesInteresse := .nein,
                 beeintraechtigungMoeglich := .ja } = .erforderlichVerweigerbar ∧
    zustimmung { art := .ladestation false, allgemeineTeile := true, wichtigesInteresse := .ja,
                 beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja } = .erforderlichErsetzbar ∧
    zustimmung { art := .sonstige, beeintraechtigungMoeglich := .nein } = .nichtErforderlich := by decide

/-- **Beispiel (offene Wertungen, AP 177):** Ohne Angabe der Wertungen (`{ art := .sonstige }`) bleibt
    `zustimmung` bei `Zustimmung.erforderlichkeitOffen` und `ersetzbarW` bei `offen`. Bei entschiedener
    Erforderlichkeit (`beeintraechtigungMoeglich := ja`) und offener Schädigungswertung (`keineSchaedigung := offen`)
    ist das Ergebnis `erforderlichErsetzungOffen`. Bei fremden Objekten ohne wesentliche und dauernde
    Beeinträchtigung (`wesentlichUndDauernd := nein`) und ohne Schädigung (`keineSchaedigung := ja`)
    entscheidet `zumutbar`; bleibt `wesentlichUndDauernd` offen, ergibt `zumutbar := ja` noch
    `erforderlichErsetzungOffen`, `zumutbar := nein` dagegen schon `erforderlichVerweigerbar`. -/
theorem zumutbar_offen_beispiel :
    let a0 : Aenderung := { art := .sonstige }
    let a1 : Aenderung := { art := .sonstige, beeintraechtigungMoeglich := .ja }
    let a2 : Aenderung := { art := .sonstige, beeintraechtigungMoeglich := .ja,
                            keineSchaedigung := .ja, fremdeObjekte := true,
                            wesentlichUndDauernd := .nein }
    zustimmung a0 = .erforderlichkeitOffen ∧ ersetzbarW a0 = .offen ∧
    zustimmung a1 = .erforderlichErsetzungOffen ∧ ersetzbarW a1 = .offen ∧
    zustimmung { a2 with zumutbar := .ja } = .erforderlichErsetzbar ∧
    zustimmung { a2 with zumutbar := .nein } = .erforderlichVerweigerbar ∧
    zustimmung a2 = .erforderlichErsetzungOffen ∧ ersetzbarW a2 = .offen ∧
    zustimmung { a2 with wesentlichUndDauernd := .offen, zumutbar := .ja } = .erforderlichErsetzungOffen ∧
    zustimmung { a2 with wesentlichUndDauernd := .offen, zumutbar := .nein } = .erforderlichVerweigerbar := by decide

/-- **Beispiel (was bei offenen Wertungen feststeht, `nein`-Zweig, AP 177):** Beeinträchtigt die Änderung das
    Wohnungseigentum des Betroffenen wesentlich und dauernd (Z 3: `wesentlichUndDauernd := ja`) oder
    schädigt sie (Z 1: `keineSchaedigung := nein`) oder fehlt bei allgemeinen Teilen Z 2, ist die
    Zustimmung nicht ersetzbar (`nein`), gleich wie die übrigen offenen Wertungen (`keineSchaedigung`,
    `wesentlichUndDauernd` beziehungsweise `zumutbar`) ausfallen (`ersetzbarW_bestimmt_bleibt`). -/
theorem zumutbar_offen_bleibt_nein :
    let a : Aenderung := { art := .sonstige, beeintraechtigungMoeglich := .ja,
                           fremdeObjekte := true, wesentlichUndDauernd := .ja }
    ersetzbarW a = .nein ∧
    ersetzbarW { a with keineSchaedigung := .ja, zumutbar := .ja } = .nein ∧
    ersetzbarW { a with keineSchaedigung := .nein, zumutbar := .nein } = .nein ∧
    zustimmung a = .erforderlichVerweigerbar ∧
    ersetzbarW { art := .sonstige, keineSchaedigung := .nein } = .nein ∧
    ersetzbarW { art := .sonstige, allgemeineTeile := true, uebungDesVerkehrs := .nein, wichtigesInteresse := .nein } = .nein := by decide

/-- **Beispiel (was bei offener Wertung feststeht, `ja`-Zweig, AP 177):** Betrifft die Änderung keine fremden
    Objekte und schädigt sie nicht (`keineSchaedigung := ja`), ist die Zustimmung ersetzbar, gleich wie die
    Wertungen `wesentlichUndDauernd` und `zumutbar` ausfallen; sie zählen nur bei fremden Objekten (Z 3).
    Bei offener Wertung `zumutbar` steht das Ergebnis `ja` schon fest und bleibt bei jeder Entscheidung
    (`ersetzbarW_bleibt`). -/
theorem zumutbar_offen_bleibt_ja :
    let a : Aenderung := { art := .sonstige, beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja }
    ersetzbarW a = .ja ∧ ersetzbarW { a with zumutbar := .ja } = .ja ∧ ersetzbarW { a with zumutbar := .nein } = .ja ∧
    ersetzbarW { a with wesentlichUndDauernd := .ja } = .ja ∧
    zustimmung a = .erforderlichErsetzbar := by decide

/-- **Beispiel (wichtiges Interesse, AP 209c):** Bei einer Schnellladestation an allgemeinen Teilen (weder „jedenfalls“ noch
    üblich) hängt die Ersetzbarkeit am wichtigen Interesse: offen ergibt `erforderlichErsetzungOffen`, `ja`
    `erforderlichErsetzbar`, `nein` `erforderlichVerweigerbar`. Was schon feststeht, schlägt das offene wichtige Interesse:
    eine „jedenfalls“-Änderung (Langsamladen) und eine Änderung ohne allgemeine Teile sind auch bei offenem wichtigem
    Interesse ersetzbar, eine Schädigung (Z 1) macht die Zustimmung auch dann unersetzbar. -/
theorem wichtiges_interesse_offen :
    let a : Aenderung := { art := .ladestation false, allgemeineTeile := true, uebungDesVerkehrs := .nein,
                           beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja }
    a.wichtigesInteresse = .offen ∧ z2Wertung a = .offen ∧ ersetzbarW a = .offen ∧
    zustimmung a = .erforderlichErsetzungOffen ∧
    zustimmung { a with wichtigesInteresse := .ja } = .erforderlichErsetzbar ∧
    zustimmung { a with wichtigesInteresse := .nein } = .erforderlichVerweigerbar ∧
    zustimmung { a with art := .ladestation true } = .erforderlichErsetzbar ∧
    zustimmung { a with allgemeineTeile := false } = .erforderlichErsetzbar ∧
    zustimmung { a with uebungDesVerkehrs := .ja } = .erforderlichErsetzbar ∧
    zustimmung { a with keineSchaedigung := .nein } = .erforderlichVerweigerbar := by decide

/-- Die Änderung als Eingabe (Schnittstelle `Grundlagen.WertungSchnittstelle`, AP 209c Gruppe 7, Issue #807): `a'` verfeinert `a`
    im Sinn von `Aenderung.Verfeinert`; entschieden heißt: keine der sieben Wertungen (`beeintraechtigungMoeglich`,
    `keineSchaedigung`, `uebungDesVerkehrs`, `wichtigesInteresse`, `wesentlichUndDauernd`, `zumutbar`, `anschlussUnzumutbar`) ist
    `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Aenderung :=
  ⟨Aenderung.Verfeinert,
   fun a => a.beeintraechtigungMoeglich ≠ .offen ∧ a.keineSchaedigung ≠ .offen ∧ a.uebungDesVerkehrs ≠ .offen ∧
     a.wichtigesInteresse ≠ .offen ∧ a.wesentlichUndDauernd ≠ .offen ∧ a.zumutbar ≠ .offen ∧
     a.anschlussUnzumutbar ≠ .offen⟩

/-- **Satz (Monotonie, `ersetzbarW`, Schnittstelle):** Entscheidet man offene Wertungen, verfeinert sich die Ersetzbarkeit. -/
theorem ersetzbarW_monoton : Grundlagen.WertungSchnittstelle.Monoton ersetzbarW := fun _ _ h => ersetzbarW_mono h

/-- Hilfssatz: `entscheideWertung` verteilt sich über eine Fallunterscheidung. -/
private theorem entscheideWertung_ite (c : Prop) [Decidable c] (x y w : Grundlagen.Wertung.Wertung) :
    Grundlagen.WertungSchnittstelle.entscheideWertung (if c then x else y) w =
      if c then Grundlagen.WertungSchnittstelle.entscheideWertung x w
      else Grundlagen.WertungSchnittstelle.entscheideWertung y w := by
  split <;> rfl

open Grundlagen.WertungSchnittstelle in
/-- **Satz (Exaktheit, `ersetzbarW`, AP 209c Gruppe 7, Issue #807):** Ist die Ersetzbarkeit offen, gibt es zwei Verfeinerungen der
    Wertungen, die sie zu `ja` und zu `nein` entscheiden: `keineSchaedigung`, `uebungDesVerkehrs`, `wichtigesInteresse`,
    `anschlussUnzumutbar` und `zumutbar` werden in dieselbe Richtung entschieden, `wesentlichUndDauernd` (unter „nicht“) in die
    Gegenrichtung. Jede dieser Wertungen kommt in `ersetzbarW` genau einmal vor (read-once: `Exakt.entscheide`). -/
theorem ersetzbarW_exakt : Exakt ersetzbarW := by
  refine Exakt.entscheide
    (fun pos a => { a with
      keineSchaedigung := entscheideWertung a.keineSchaedigung (Grundlagen.Wertung.Wertung.ofBool pos)
      uebungDesVerkehrs := entscheideWertung a.uebungDesVerkehrs (Grundlagen.Wertung.Wertung.ofBool pos)
      wichtigesInteresse := entscheideWertung a.wichtigesInteresse (Grundlagen.Wertung.Wertung.ofBool pos)
      anschlussUnzumutbar := entscheideWertung a.anschlussUnzumutbar (Grundlagen.Wertung.Wertung.ofBool pos)
      zumutbar := entscheideWertung a.zumutbar (Grundlagen.Wertung.Wertung.ofBool pos)
      wesentlichUndDauernd := entscheideWertung a.wesentlichUndDauernd (Grundlagen.Wertung.Wertung.ofBool (!pos)) })
    ?_ ?_
  · intro pos a
    exact ⟨rfl, rfl, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _, entscheideWertung_verfeinert _ _,
      entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _⟩
  · intro pos a
    unfold ersetzbarW z2Wertung z3Wertung Aenderung.rundfunkZweig
    dsimp only
    rw [entscheideWertung_und, entscheideWertung_und, entscheideWertung_oder, entscheideWertung_ofBool,
      entscheideWertung_oder, entscheideWertung_oder, entscheideWertung_ite, entscheideWertung_ite,
      entscheideWertung_und, entscheideWertung_nicht]
    rfl

/-- **Satz (Monotonie und Exaktheit, `ersetzbarW`, Schnittstelle):** Die Ersetzbarkeit der Zustimmung ist offen genau dann, wenn
    zwei Verfeinerungen der Wertungen verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem ersetzbarW_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton ersetzbarW ∧ Grundlagen.WertungSchnittstelle.Exakt ersetzbarW :=
  ⟨ersetzbarW_monoton, ersetzbarW_exakt⟩

/-- **Satz (Vollständigkeit, `ersetzbarW`):** Sind alle Wertungen der Änderung entschieden, ist die Ersetzbarkeit entschieden. -/
theorem ersetzbarW_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig ersetzbarW := by
  rintro a ⟨_, hks, hue, hwi, hwes, hzu, hun⟩
  show ersetzbarW a ≠ .offen
  unfold ersetzbarW z2Wertung z3Wertung Aenderung.rundfunkZweig
  have hr : (if a.art.istRundfunk then a.anschlussUnzumutbar else .nein) ≠ Grundlagen.Wertung.Wertung.offen := by
    split <;> first | exact hun | decide
  revert hks hue hwi hwes hzu hr
  generalize (if a.art.istRundfunk then a.anschlussUnzumutbar else .nein) = r
  cases a.keineSchaedigung <;> cases a.uebungDesVerkehrs <;> cases a.wichtigesInteresse <;> cases r <;>
    cases a.fremdeObjekte <;> cases a.wesentlichUndDauernd <;> cases a.zumutbar <;>
    cases (!a.allgemeineTeile || jedenfallsNichtVerweigerbar a.art) <;>
    simp [Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.nicht,
      Grundlagen.Wertung.Wertung.ofBool]

/-- **Beispiel (offene Übung des Verkehrs und offene Zumutbarkeit des Anschlusses, AP 209c Gruppe 7):** Bei einer Schnellladestation
    an allgemeinen Teilen hängt die Ersetzbarkeit an Übung des Verkehrs und wichtigem Interesse: Sind beide offen, ist sie offen;
    ist eine `ja`, ist sie `ja`; sind beide `nein`, ist sie `nein`; die Tatsachenseite („jedenfalls“, keine allgemeinen Teile)
    schlägt beide offenen Wertungen. Beim Rundfunkempfang kommt es auf die Zumutbarkeit des Anschlusses an: Ist der Anschluss
    technisch nicht möglich (`.rundfunkEmpfang true`), ist die Zustimmung ersetzbar, gleich wie die Zumutbarkeit
    ausfällt; sonst hängt es an `anschlussUnzumutbar`. -/
theorem uebung_anschluss_offen_beispiele :
    let a : Aenderung := { art := .ladestation false, allgemeineTeile := true, beeintraechtigungMoeglich := .ja,
                           keineSchaedigung := .ja }
    let r : Aenderung := { art := .rundfunkEmpfang false, allgemeineTeile := true, uebungDesVerkehrs := .nein,
                           wichtigesInteresse := .nein, beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja }
    ersetzbarW a = .offen ∧ ersetzbarW { a with uebungDesVerkehrs := .ja } = .ja ∧
    ersetzbarW { a with wichtigesInteresse := .ja } = .ja ∧
    ersetzbarW { a with uebungDesVerkehrs := .nein } = .offen ∧
    ersetzbarW { a with wichtigesInteresse := .nein } = .offen ∧
    ersetzbarW { a with uebungDesVerkehrs := .nein, wichtigesInteresse := .nein } = .nein ∧
    ersetzbarW { a with uebungDesVerkehrs := .offen, art := .ladestation true } = .ja ∧
    ersetzbarW { a with allgemeineTeile := false } = .ja ∧
    ersetzbarW r = .offen ∧ ersetzbarW { r with anschlussUnzumutbar := .ja } = .ja ∧
    ersetzbarW { r with anschlussUnzumutbar := .nein } = .nein ∧
    ersetzbarW { r with art := .rundfunkEmpfang true } = .ja ∧
    ersetzbarW { r with art := .rundfunkEmpfang true, anschlussUnzumutbar := .nein } = .ja ∧
    ersetzbarW { r with art := .rundfunkEmpfang true, allgemeineTeile := false, anschlussUnzumutbar := .nein } = .ja ∧
    ersetzbarW { r with art := .rundfunkEmpfang false, anschlussUnzumutbar := .nein } = .nein ∧
    ersetzbarW { r with art := .sonstige } = .nein ∧
    zustimmung { a with beeintraechtigungMoeglich := .ja } = .erforderlichErsetzungOffen := by
  decide

/-- `ersetzbarW_bleibt`, `ersetzbarW_bestimmt_bleibt` und `zustimmung_bestimmt_bleibt` auf konkrete
    Beispiele angewendet (Nicht-Leerheit der Annahmen: offene Wertung wird echt verfeinert, Ergebnis steht
    schon fest). -/
example : ersetzbarW { art := .sonstige, keineSchaedigung := .ja, zumutbar := .nein } =
    ersetzbarW { art := .sonstige, keineSchaedigung := .ja } :=
  ersetzbarW_bleibt { art := .sonstige, keineSchaedigung := .ja } .nein rfl (by decide)

example : ersetzbarW { art := .sonstige, fremdeObjekte := true, wesentlichUndDauernd := .ja,
                       keineSchaedigung := .ja, zumutbar := .ja } =
    ersetzbarW { art := .sonstige, fremdeObjekte := true, wesentlichUndDauernd := .ja } :=
  ersetzbarW_bestimmt_bleibt
    ⟨rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
    (by decide)

example : zustimmung { art := .sonstige, beeintraechtigungMoeglich := .nein, keineSchaedigung := .nein } =
    zustimmung { art := .sonstige, beeintraechtigungMoeglich := .nein } :=
  zustimmung_bestimmt_bleibt
    ⟨rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
    (by decide) (by decide)

example : zustimmung { art := .ladestation false, allgemeineTeile := true, uebungDesVerkehrs := .nein, wichtigesInteresse := .nein,
                       beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja } =
    zustimmung { art := .ladestation false, allgemeineTeile := true, uebungDesVerkehrs := .nein, wichtigesInteresse := .nein,
                 beeintraechtigungMoeglich := .ja } :=
  zustimmung_bestimmt_bleibt
    ⟨rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
    (by decide) (by decide)

/-- Die steckerfertige Balkon-PV nimmt allgemeine Teile in Anspruch (Balkon, Außenwand): Bei angenommener
    Beeinträchtigungsmöglichkeit (`beeintraechtigungMoeglich := ja`) und keiner Schädigung
    (`keineSchaedigung := ja`) ist die Zustimmung trotzdem ersetzbar, weil sie eine Photovoltaikanlage am
    Balkon ist (Abs 2 Z 2). -/
theorem pv_steckerfertig_ersetzbar :
    zustimmung { art := .pvSteckerfertig, allgemeineTeile := true,
                 beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja } = .erforderlichErsetzbar := by decide

/-- Die „jedenfalls“-Änderungen bringen nur den Vorteil bei Z 2: Eine Schädigung (Z 1) hebt die
    Ersetzbarkeit trotzdem auf. -/
theorem schaedigung_blockiert_immer (a : Aenderung) (h : a.keineSchaedigung = .nein) :
    ersetzbarW a = .nein := by
  simp [ersetzbarW, h, Grundlagen.Wertung.Wertung.und]

/-- Langsamladen ist, wenn nichts schädigt (`keineSchaedigung = ja`) und keine fremden Objekte betroffen
    sind, immer ersetzbar: Übung oder wichtiges Interesse brauchen die Ladestation nicht. -/
theorem langsamladen_immer_ersetzbar (a : Aenderung) (hart : a.art = .ladestation true)
    (hs : a.keineSchaedigung = .ja) (hf : a.fremdeObjekte = false) : ersetzbarW a = .ja := by
  simp [ersetzbarW, z2Wertung, z3Wertung, Aenderung.rundfunkZweig, hart, hs, hf, jedenfallsNichtVerweigerbar,
    Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.ofBool]

/-- Mehrkosten für die Erhaltung allgemeiner Teile trägt der Änderer nur, wenn die Änderung allgemeine
    Teile in Anspruch nimmt (Abs 6); die Mehrkosten sind Cent. -/
def mehrkostenDesAenderers (allgemeineTeileInAnspruch : Bool) (mehrkosten : Nat) : Nat :=
  if allgemeineTeileInAnspruch then mehrkosten else 0

/-- Ohne Inanspruchnahme allgemeiner Teile trägt der Änderer keine Mehrkosten, mit Inanspruchnahme
    alle, die durch die Änderung entstehen. -/
theorem mehrkosten_nur_bei_allgemeinen_teilen (m : Nat) :
    mehrkostenDesAenderers false m = 0 ∧ mehrkostenDesAenderers true m = m := by
  simp [mehrkostenDesAenderers]

/-! ## Zustimmungsfiktion (Abs 5) -/

/-- Die Verständigung eines anderen Wohnungseigentümers. Die Wertung `beschreibungKlar` („klar und
    verständlich beschrieben“, Abs 5 Satz 2) ist seit AP 177 eine `Wertung` mit Voreinstellung `offen`
    (früher `Bool := true`). Die Verfahrenstatsachen `uebersandt` und `rechtsfolgenGenannt` haben
    Voreinstellung `true` (ohne gegenteilige Angabe in Richtung `zustimmungFingiert`). -/
structure Verstaendigung where
  /-- Durch Übersendung auf die in § 24 Abs 5 bestimmte Weise (an die Anschrift seines Objekts oder die
      bekannt gegebene Zustellanschrift; Voreinstellung `true`, wirkt in Richtung `zustimmungFingiert`). -/
  uebersandt : Bool := true
  /-- Die geplante Änderung ist klar und verständlich beschrieben (Wertung; Voreinstellung `offen`, nicht
      entschieden). -/
  beschreibungKlar : Grundlagen.Wertung.Wertung := .offen
  /-- Die Rechtsfolgen des Unterbleibens eines Widerspruchs sind genannt (Voreinstellung `true`, wirkt in
      Richtung `zustimmungFingiert`). -/
  rechtsfolgenGenannt : Bool := true
  /-- Tag des Zugangs. -/
  zugang : Tag
  deriving DecidableEq, Repr

/-- Verfeinerung einer `Verstaendigung`: Übersendung, Rechtsfolgenhinweis und Zugang stimmen überein, und
    `beschreibungKlar` wird im Sinn von `Grundlagen.Wertung.Wertung.Verfeinert` verfeinert. -/
def Verstaendigung.Verfeinert (v v' : Verstaendigung) : Prop :=
  v.uebersandt = v'.uebersandt ∧
  v.rechtsfolgenGenannt = v'.rechtsfolgenGenannt ∧
  v.zugang = v'.zugang ∧
  Grundlagen.Wertung.Wertung.Verfeinert v.beschreibungKlar v'.beschreibungKlar

/-- Ein Widerspruch. -/
structure Widerspruch where
  /-- Tag der Übermittlung an den Änderungswilligen. -/
  tag : Tag
  /-- Auf Papier oder in dauerhaft speicherbarer elektronischer Form übermittelt (konservative
      Voreinstellung `true` gegen `zustimmungFingiert`). -/
  formgerecht : Bool := true
  deriving DecidableEq, Repr

/-- Stand der Zustimmung eines Wohnungseigentümers nach Abs 5. -/
inductive Fiktion where
  /-- Die Änderung gehört nicht zu den Fällen des Abs 5. -/
  | nichtAnwendbar
  /-- Die Verständigung genügt nicht (nicht übersandt, nicht klar beschrieben oder ohne Hinweis auf
      die Rechtsfolgen): die Frist beginnt nicht. -/
  | verstaendigungMangelhaft
  /-- Die Änderung ist fiktionsfähig, die Verständigung wurde übersandt und nennt die Rechtsfolgen, aber
      ob die Beschreibung „klar und verständlich“ ist (`beschreibungKlar`), ist `offen` (AP 177): weder
      Mangel noch Fiktion steht fest. Die Prüfreihenfolge von `fiktion` meldet diesen Ausgang auch bei einem
      rechtzeitigen, formgerechten Widerspruch (dann steht „keine Fiktion“ in beiden Verfeinerungen fest);
      auf `zustimmungGiltW` und `ausgang` hat das keine Wirkung (dort `nein`). -/
  | verstaendigungOffen
  /-- Ein rechtzeitiger, formgerechter Widerspruch liegt vor. -/
  | widersprochen
  /-- Die Frist von zwei Monaten läuft noch. -/
  | fristLaeuft
  /-- Die Zustimmung gilt als erteilt. -/
  | zustimmungFingiert
  deriving DecidableEq, Repr

/-- § 16 Abs 5 Satz 1 bis 3: `heute` ist der Tag der Beurteilung (nicht vor dem Zugang; für `heute` vor
    `v.zugang` meldet das Modell ebenfalls `.fristLaeuft`). Ein verspäteter oder formloser Widerspruch
    zählt nicht. Sichere Mängel (`!uebersandt`, `!rechtsfolgenGenannt`, `beschreibungKlar = nein`) greifen
    vor dem Offen-Ausgang `verstaendigungOffen`. -/
def fiktion (art : Art) (v : Verstaendigung) (w : Option Widerspruch) (heute : Tag) : Fiktion :=
  if !fiktionsfaehig art then .nichtAnwendbar
  else if !(v.uebersandt && v.rechtsfolgenGenannt) || v.beschreibungKlar = .nein then .verstaendigungMangelhaft
  else if v.beschreibungKlar = .offen then .verstaendigungOffen
  else
    let wirksam := match w with
      | some w => w.formgerecht && innerhalb v.zugang w.tag 2
      | none => false
    if wirksam then .widersprochen
    else if heute.hoechstens (v.zugang.plusMonateRoh 2) then .fristLaeuft
    else .zustimmungFingiert

/-- **Satz (bestimmt bleibt bestimmt, `fiktion`):** Steht bei offener Wertung `beschreibungKlar` schon ein
    bestimmtes Ergebnis fest (nicht `verstaendigungOffen`, also `nichtAnwendbar` oder
    `verstaendigungMangelhaft`), so bleibt es bei jeder Entscheidung der Wertung dabei. -/
theorem fiktion_bestimmt_bleibt (art : Art) (v : Verstaendigung) (w : Option Widerspruch) (heute : Tag)
    (b : Grundlagen.Wertung.Wertung) (h : v.beschreibungKlar = .offen)
    (hb : fiktion art v w heute ≠ .verstaendigungOffen) :
    fiktion art { v with beschreibungKlar := b } w heute = fiktion art v w heute := by
  unfold fiktion at hb ⊢
  by_cases hf : fiktionsfaehig art = true
  · by_cases hu : (v.uebersandt && v.rechtsfolgenGenannt) = true
    · exfalso; apply hb; simp [hf, hu, h]
    · simp [hf, hu]
  · simp [hf]

/-- Die Verständigung kam am 10. Jänner 2027 an. Übersendung (`uebersandt := true`) und Rechtsfolgenhinweis
    (`rechtsfolgenGenannt := true`) folgen den Voreinstellungen (wirken in Richtung `zustimmungFingiert`);
    angenommen (Wertung): die Änderung ist klar und verständlich beschrieben (`beschreibungKlar := ja`). -/
def zugangJaenner : Verstaendigung := { zugang := ⟨2027, 1, 10⟩, beschreibungKlar := .ja }

/-- Wallbox (Langsamladen) und Verständigung am 10. Jänner 2027 (klar beschrieben, `beschreibungKlar := ja`):
    Ohne Widerspruch läuft die Frist bis zum 10. März 2027; danach gilt die Zustimmung als erteilt. Ein
    Widerspruch am 9. März ist rechtzeitig (der verspätete am 11. März steht in `widerspruch_zu_spaet`).
    Bleibt `beschreibungKlar` offen, liefert `fiktion` `verstaendigungOffen`, nie `zustimmungFingiert`. -/
theorem wallbox_fiktion :
    fiktion (.ladestation true) zugangJaenner none ⟨2027, 3, 10⟩ = .fristLaeuft ∧
    fiktion (.ladestation true) zugangJaenner none ⟨2027, 3, 11⟩ = .zustimmungFingiert ∧
    fiktion (.ladestation true) zugangJaenner (some { tag := ⟨2027, 3, 9⟩ }) ⟨2027, 3, 11⟩
      = .widersprochen ∧
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 10⟩ } none ⟨2027, 3, 11⟩
      = .verstaendigungOffen := by decide

/-- Ein Widerspruch nach Ablauf der zwei Monate oder ohne Papier oder dauerhaft speicherbare Form
    hindert die Fiktion nicht. -/
theorem widerspruch_zu_spaet :
    fiktion (.ladestation true) zugangJaenner (some { tag := ⟨2027, 3, 11⟩ }) ⟨2027, 3, 12⟩
      = .zustimmungFingiert ∧
    fiktion (.ladestation true) zugangJaenner (some { tag := ⟨2027, 2, 1⟩, formgerecht := false })
      ⟨2027, 3, 12⟩ = .zustimmungFingiert := by decide

/-- Ohne ordnungsgemäße Verständigung läuft keine Frist: Fehlt der Hinweis auf die Rechtsfolgen oder
    die Übersendung (auch bei offener Klarheit der Beschreibung) oder ist die Beschreibung nicht klar
    (`beschreibungKlar := nein`), gilt auch nach Jahren nichts. -/
theorem verstaendigung_mangel :
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 10⟩, rechtsfolgenGenannt := false } none ⟨2030, 1, 1⟩
      = .verstaendigungMangelhaft ∧
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 10⟩, uebersandt := false } none ⟨2030, 1, 1⟩
      = .verstaendigungMangelhaft ∧
    fiktion (.ladestation true) { zugangJaenner with beschreibungKlar := .nein } none ⟨2030, 1, 1⟩
      = .verstaendigungMangelhaft := by decide

/-- Nicht-Leerheit von `fiktion_bestimmt_bleibt`: Fehlt die Übersendung, bleibt es auch bei `beschreibungKlar := ja`
    bei `verstaendigungMangelhaft`; beim Schnellladen bleibt `nichtAnwendbar`. -/
example :
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 10⟩, uebersandt := false, beschreibungKlar := .ja }
      none ⟨2030, 1, 1⟩ =
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 10⟩, uebersandt := false } none ⟨2030, 1, 1⟩ :=
  fiktion_bestimmt_bleibt (.ladestation true) { zugang := ⟨2027, 1, 10⟩, uebersandt := false }
    none ⟨2030, 1, 1⟩ .ja rfl (by decide)

example :
    fiktion (.ladestation false) { zugang := ⟨2027, 1, 10⟩, beschreibungKlar := .ja } none ⟨2030, 1, 1⟩ =
    fiktion (.ladestation false) { zugang := ⟨2027, 1, 10⟩ } none ⟨2030, 1, 1⟩ :=
  fiktion_bestimmt_bleibt (.ladestation false) { zugang := ⟨2027, 1, 10⟩ }
    none ⟨2030, 1, 1⟩ .ja rfl (by decide)

/-- Schnellladen und alle anderen Änderungen haben keine Fiktion (auch bei offener Beschreibungsklarheit). -/
theorem schnellladen_keine_fiktion :
    fiktion (.ladestation false) zugangJaenner none ⟨2030, 1, 1⟩ = .nichtAnwendbar ∧
    fiktion (.ladestation false) { zugang := ⟨2027, 1, 10⟩ } none ⟨2030, 1, 1⟩ = .nichtAnwendbar ∧
    fiktion .sonstige zugangJaenner none ⟨2030, 1, 1⟩ = .nichtAnwendbar := by decide

/-- Wer rechtzeitig und formgerecht widerspricht, dessen Zustimmung gilt nie als erteilt, wann auch
    immer man fragt. -/
theorem widerspruch_verhindert_fiktion (art : Art) (v : Verstaendigung) (w : Widerspruch) (heute : Tag)
    (hw : w.formgerecht = true) (hz : innerhalb v.zugang w.tag 2 = true) :
    fiktion art v (some w) heute ≠ .zustimmungFingiert := by
  unfold fiktion
  simp only [hw, hz, Bool.and_self]
  split <;> try simp
  split <;> try simp
  split <;> simp

/-- Eine Fiktion tritt nie ein, solange die Frist läuft: Wer vor dem Ablauf fragt, bekommt nie
    „Zustimmung gilt“. -/
theorem fiktion_nie_vor_fristablauf (art : Art) (v : Verstaendigung) (w : Option Widerspruch) (heute : Tag)
    (h : heute.hoechstens (v.zugang.plusMonateRoh 2) = true) :
    fiktion art v w heute ≠ .zustimmungFingiert := by
  unfold fiktion
  simp only [h]
  split <;> try simp
  split <;> try simp
  split <;> try simp
  split <;> (try split) <;> simp

/-- Was ein einzelner Wohnungseigentümer gesagt hat. -/
inductive Reaktion where
  /-- Er hat ausdrücklich zugestimmt. -/
  | zugestimmt
  /-- Er hat nichts gesagt, die Fiktion entscheidet. -/
  | still
  /-- Er hat rechtzeitig und formgerecht widersprochen. -/
  | widerspruch
  deriving DecidableEq, Repr

/-- Die Zustimmung eines Wohnungseigentümers als `Wertung`: ausdrücklich (`ja`), Widerspruch (`nein`),
    oder beim Schweigen nach `fiktion` (`zustimmungFingiert` ergibt `ja`; `verstaendigungOffen` ergibt vor
    Ablauf der Frist `nein`, weil die Zustimmung dann bei keiner Entscheidung von `beschreibungKlar`
    fingiert sein kann, und erst nach Ablauf der Frist `offen`; sonst `nein`). Das gilt nur für die
    Zustimmung als solche, nicht dafür, dass ein wesentlich und dauernd Beeinträchtigter dulden müsste
    (Abs 5 letzter Satz). -/
def zustimmungGiltW (art : Art) (v : Verstaendigung) (r : Reaktion) (heute : Tag) :
    Grundlagen.Wertung.Wertung :=
  match r with
  | .zugestimmt => .ja
  | .widerspruch => .nein
  | .still =>
    match fiktion art v none heute with
    | .zustimmungFingiert => .ja
    | .verstaendigungOffen =>
      if heute.hoechstens (v.zugang.plusMonateRoh 2) then .nein else .offen
    | _ => .nein

/-- **Satz (Monotonie von `zustimmungGiltW`):** Verfeinert `v'` die offene Wertung `beschreibungKlar` von
    `v`, so verfeinert `zustimmungGiltW art v' r heute` das Ergebnis `zustimmungGiltW art v r heute`. -/
theorem zustimmungGiltW_mono (art : Art) {v v' : Verstaendigung} (r : Reaktion) (heute : Tag)
    (hv : v.Verfeinert v') :
    Grundlagen.Wertung.Wertung.Verfeinert (zustimmungGiltW art v r heute)
      (zustimmungGiltW art v' r heute) := by
  rcases hv with ⟨hu, hr, hz, hbk⟩
  cases r with
  | zugestimmt => exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  | widerspruch => exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  | still =>
    unfold zustimmungGiltW fiktion
    simp only [hu, hr, hz]
    by_cases hf : fiktionsfaehig art = true
    · by_cases hok : (v'.uebersandt && v'.rechtsfolgenGenannt) = true
      · cases hb : v.beschreibungKlar with
        | nein =>
          have hb' : v'.beschreibungKlar = .nein :=
            (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hb] using hbk) (by decide)).symm
          simp [hf, hok, hb', Grundlagen.Wertung.Wertung.verfeinert_refl]
        | ja =>
          have hb' : v'.beschreibungKlar = .ja :=
            (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hb] using hbk) (by decide)).symm
          simp [hf, hok, hb', Grundlagen.Wertung.Wertung.verfeinert_refl]
        | offen =>
          by_cases hfr : heute.hoechstens (v'.zugang.plusMonateRoh 2) = true
          · cases v'.beschreibungKlar <;>
              simp [hf, hok, hfr, Grundlagen.Wertung.Wertung.verfeinert_refl]
          · simp [hf, hok, hfr, Grundlagen.Wertung.Wertung.offen_verfeinert]
      · simp [hf, hok, Grundlagen.Wertung.Wertung.verfeinert_refl]
    · simp [hf, Grundlagen.Wertung.Wertung.verfeinert_refl]

/-- Punktweise Verfeinerung einer Liste von `(Verstaendigung, Reaktion)`-Paaren: gleiche Länge, gleiche
    Reaktionen und jede Verständigung wird im Sinn von `Verstaendigung.Verfeinert` verfeinert. -/
inductive ReaktionenVerfeinert :
    List (Verstaendigung × Reaktion) → List (Verstaendigung × Reaktion) → Prop where
  | nil : ReaktionenVerfeinert [] []
  | cons {v v' : Verstaendigung} {r : Reaktion} {ps ps' : List (Verstaendigung × Reaktion)} :
      v.Verfeinert v' → ReaktionenVerfeinert ps ps' →
      ReaktionenVerfeinert ((v, r) :: ps) ((v', r) :: ps')

/-- Ob die Zustimmung aller anderen Wohnungseigentümer gilt (Kleene-„und“ über alle Miteigentümer): ein
    einzelnes `nein` (Widerspruch oder fehlende Fiktion) ergibt `nein`, auch wenn bei anderen die
    Verständigung offen ist. -/
def alleZugestimmtW (art : Art) (andere : List (Verstaendigung × Reaktion)) (heute : Tag) :
    Grundlagen.Wertung.Wertung :=
  andere.foldl (fun acc p => Grundlagen.Wertung.Wertung.und acc (zustimmungGiltW art p.1 p.2 heute)) .ja

private theorem foldl_alleZugestimmtW_mono (art : Art) (heute : Tag) :
    ∀ {andere andere' : List (Verstaendigung × Reaktion)} {acc acc' : Grundlagen.Wertung.Wertung},
      Grundlagen.Wertung.Wertung.Verfeinert acc acc' →
      ReaktionenVerfeinert andere andere' →
      Grundlagen.Wertung.Wertung.Verfeinert
        (andere.foldl (fun a p => Grundlagen.Wertung.Wertung.und a (zustimmungGiltW art p.1 p.2 heute)) acc)
        (andere'.foldl (fun a p => Grundlagen.Wertung.Wertung.und a (zustimmungGiltW art p.1 p.2 heute)) acc')
  | [], [], _, _, hacc, .nil => hacc
  | _, _, _, _, hacc, .cons hv hps => by
    simp only [List.foldl]
    exact foldl_alleZugestimmtW_mono art heute
      (Grundlagen.Wertung.Wertung.und_mono hacc (zustimmungGiltW_mono art _ heute hv)) hps

/-- **Satz (Monotonie von `alleZugestimmtW`):** Verfeinert jeder Eintrag von `andere'` die offene Wertung
    `beschreibungKlar` des entsprechenden Eintrags von `andere`, so verfeinert `alleZugestimmtW` das
    Ergebnis. -/
theorem alleZugestimmtW_mono (art : Art) {andere andere' : List (Verstaendigung × Reaktion)} (heute : Tag)
    (hl : ReaktionenVerfeinert andere andere') :
    Grundlagen.Wertung.Wertung.Verfeinert (alleZugestimmtW art andere heute)
      (alleZugestimmtW art andere' heute) :=
  foldl_alleZugestimmtW_mono art heute (Grundlagen.Wertung.Wertung.verfeinert_refl _) hl

/-- Wo steht die Änderung, wenn alle anderen Wohnungseigentümer verständigt wurden? -/
inductive Ausgang where
  /-- Es ist keine Zustimmung nötig. -/
  | ohneZustimmung
  /-- Alle anderen haben ausdrücklich oder durch Fiktion zugestimmt. Wer wesentlich und dauernd
      beeinträchtigt wäre, muss trotzdem nicht dulden (Abs 5 letzter Satz). -/
  | zugestimmt
  /-- Es fehlt Zustimmung, die gerichtlich ersetzt werden kann. -/
  | gerichtlicheErsetzungMoeglich
  /-- Es fehlt Zustimmung, und das Gericht ersetzt sie nicht. -/
  | zustimmungFehlt
  /-- Ob überhaupt eine Zustimmung nötig ist (`beeintraechtigungMoeglich`), ist nicht entschieden (AP 177). -/
  | erforderlichkeitOffen
  /-- Eine Zustimmung ist nötig, kein Miteigentümer hat widersprochen oder sicher nicht zugestimmt, aber
      bei mindestens einem Schweigenden ist `beschreibungKlar` nach Ablauf der Frist offen (AP 177). -/
  | fiktionOffen
  /-- Es fehlt Zustimmung; ob das Gericht sie ersetzen kann, hängt an mindestens einer nicht entschiedenen
      Wertung (`keineSchaedigung`, `wesentlichUndDauernd` oder `zumutbar` bei fremden Objekten, AP 177). -/
  | ersetzungOffen
  deriving DecidableEq, Repr

/-- Zusammenfassung aller anderen Wohnungseigentümer: Jeder hat eine Verständigung (`v`) und eine
    Reaktion. -/
def ausgang (a : Aenderung) (andere : List (Verstaendigung × Reaktion)) (heute : Tag) : Ausgang :=
  match a.beeintraechtigungMoeglich with
  | .nein => .ohneZustimmung
  | .offen => .erforderlichkeitOffen
  | .ja =>
    match alleZugestimmtW a.art andere heute with
    | .ja => .zugestimmt
    | .offen => .fiktionOffen
    | .nein =>
      match ersetzbarW a with
      | .ja => .gerichtlicheErsetzungMoeglich
      | .nein => .zustimmungFehlt
      | .offen => .ersetzungOffen

/-- **Satz (bestimmt bleibt bestimmt, `ausgang`):** Ist `ausgang a andere heute` keiner der drei
    Offen-Ausgänge (`erforderlichkeitOffen`, `fiktionOffen`, `ersetzungOffen`), so bleibt der Ausgang bei
    jeder Verfeinerung von `a` und der Verständigungen in `andere` gleich. -/
theorem ausgang_bestimmt_bleibt {a a' : Aenderung} {andere andere' : List (Verstaendigung × Reaktion)}
    {heute : Tag} (ha : a.Verfeinert a') (hl : ReaktionenVerfeinert andere andere')
    (h1 : ausgang a andere heute ≠ .erforderlichkeitOffen)
    (h2 : ausgang a andere heute ≠ .fiktionOffen)
    (h3 : ausgang a andere heute ≠ .ersetzungOffen) :
    ausgang a' andere' heute = ausgang a andere heute := by
  have he := ersetzbarW_mono ha
  have hart := ha.1
  have hbm := ha.2.2.2.2.2.1
  have haz := alleZugestimmtW_mono a.art heute hl
  cases hbm0 : a.beeintraechtigungMoeglich with
  | offen =>
    exfalso; apply h1; simp [ausgang, hbm0]
  | nein =>
    have hbm' : a'.beeintraechtigungMoeglich = .nein :=
      (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hbm0] using hbm) (by decide)).symm
    simp [ausgang, hbm0, hbm']
  | ja =>
    have hbm' : a'.beeintraechtigungMoeglich = .ja :=
      (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hbm0] using hbm) (by decide)).symm
    cases haz0 : alleZugestimmtW a.art andere heute with
    | offen =>
      exfalso; apply h2; simp [ausgang, hbm0, haz0]
    | ja =>
      have haz' : alleZugestimmtW a'.art andere' heute = .ja := by
        rw [← hart]
        exact (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [haz0] using haz) (by decide)).symm
      simp [ausgang, hbm0, hbm', haz0, haz']
    | nein =>
      have haz' : alleZugestimmtW a'.art andere' heute = .nein := by
        rw [← hart]
        exact (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [haz0] using haz) (by decide)).symm
      cases he0 : ersetzbarW a with
      | offen =>
        exfalso; apply h3; simp [ausgang, hbm0, haz0, he0]
      | ja =>
        have he' : ersetzbarW a' = .ja :=
          (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [he0] using he) (by decide)).symm
        simp [ausgang, hbm0, hbm', haz0, haz', he0, he']
      | nein =>
        have he' : ersetzbarW a' = .nein :=
          (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [he0] using he) (by decide)).symm
        simp [ausgang, hbm0, hbm', haz0, haz', he0, he']

/-- Eine Wallbox ohne Schädigung (`keineSchaedigung := ja`, `beeintraechtigungMoeglich := ja`) mit zwei
    Nachbarn (klar verständigt, `beschreibungKlar := ja`): Einer stimmt zu, der andere schweigt zwei Monate:
    die Zustimmung aller gilt. Widerspricht der andere, bleibt der Weg zum Gericht. Bleibt `beschreibungKlar`
    beim Schweigenden nach Ablauf der Frist offen, liefert `ausgang` `fiktionOffen`; vor Ablauf der Frist
    (10. März 2027) steht die fehlende Fiktion dagegen schon fest (`gerichtlicheErsetzungMoeglich`, beziehungsweise
    `zustimmungFehlt` bei `keineSchaedigung := nein`). -/
theorem wallbox_ausgang :
    let wallbox : Aenderung := { art := .ladestation true, allgemeineTeile := true,
                                 beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja }
    ausgang wallbox [(zugangJaenner, .zugestimmt), (zugangJaenner, .still)] ⟨2027, 3, 11⟩ = .zugestimmt ∧
    ausgang wallbox [(zugangJaenner, .zugestimmt), (zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩
      = .gerichtlicheErsetzungMoeglich ∧
    ausgang wallbox [(zugangJaenner, .zugestimmt), (zugangJaenner, .still)] ⟨2027, 3, 10⟩
      = .gerichtlicheErsetzungMoeglich ∧
    ausgang wallbox [(zugangJaenner, .zugestimmt), ({ zugang := ⟨2027, 1, 10⟩ }, .still)] ⟨2027, 3, 11⟩
      = .fiktionOffen ∧
    ausgang wallbox [(zugangJaenner, .zugestimmt), ({ zugang := ⟨2027, 1, 10⟩ }, .still)] ⟨2027, 3, 10⟩
      = .gerichtlicheErsetzungMoeglich ∧
    ausgang { wallbox with keineSchaedigung := .nein } [({ zugang := ⟨2027, 1, 10⟩ }, .still)] ⟨2027, 3, 10⟩
      = .zustimmungFehlt ∧
    ausgang { art := .ladestation false, allgemeineTeile := true, uebungDesVerkehrs := .nein, wichtigesInteresse := .nein,
              beeintraechtigungMoeglich := .ja }
      [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .zustimmungFehlt := by decide

/-- Nicht-Leerheit von `ausgang_bestimmt_bleibt`: Vor Ablauf der Zweimonatsfrist steht `zustimmungFehlt` bei
    `keineSchaedigung := nein` auch bei offener `beschreibungKlar` fest und bleibt bei jeder Verfeinerung
    gleich. -/
example :
    let a : Aenderung := { art := .ladestation true, allgemeineTeile := true,
                           beeintraechtigungMoeglich := .ja, keineSchaedigung := .nein }
    ausgang a [(zugangJaenner, .still)] ⟨2027, 3, 10⟩ =
    ausgang a [({ zugang := ⟨2027, 1, 10⟩ }, .still)] ⟨2027, 3, 10⟩ :=
  ausgang_bestimmt_bleibt
    ⟨rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
    (ReaktionenVerfeinert.cons
      ⟨rfl, rfl, rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _⟩
      ReaktionenVerfeinert.nil)
    (by decide) (by decide) (by decide)

/-- **Beispiel (AP 177):** Bei fremden Objekten, angenommener Beeinträchtigungsmöglichkeit, keiner Schädigung
    und keiner wesentlichen und dauernden Beeinträchtigung (`wesentlichUndDauernd := nein`), aber offener
    Zumutbarkeit fehlt einem Widerspruch gegenüber die Zustimmung, und ob das Gericht sie ersetzt, ist offen
    (`ersetzungOffen`); mit `ja` wäre es `gerichtlicheErsetzungMoeglich`, mit `nein` `zustimmungFehlt`. Bleibt
    `wesentlichUndDauernd` bei `zumutbar := ja` offen, bleibt es ebenfalls `ersetzungOffen`. Bleibt schon
    `beeintraechtigungMoeglich` offen, ist der Ausgang `Ausgang.erforderlichkeitOffen`. -/
theorem ausgang_zumutbar_offen :
    let a : Aenderung := { art := .sonstige, beeintraechtigungMoeglich := .ja,
                           keineSchaedigung := .ja, fremdeObjekte := true,
                           wesentlichUndDauernd := .nein }
    ausgang a [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .ersetzungOffen ∧
    ausgang { a with zumutbar := .ja } [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .gerichtlicheErsetzungMoeglich ∧
    ausgang { a with zumutbar := .nein } [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .zustimmungFehlt ∧
    ausgang { a with wesentlichUndDauernd := .offen, zumutbar := .ja }
      [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .ersetzungOffen ∧
    ausgang { art := .sonstige } [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .erforderlichkeitOffen := by decide

private theorem foldl_und_nein (art : Art) (rest : List (Verstaendigung × Reaktion)) (heute : Tag) :
    rest.foldl (fun acc p => Grundlagen.Wertung.Wertung.und acc (zustimmungGiltW art p.1 p.2 heute)) .nein = .nein := by
  induction rest with
  | nil => rfl
  | cons _ xs ih =>
    simp only [List.foldl, Grundlagen.Wertung.Wertung.und]
    exact ih

/-- Fehlt auch nur einer, der zustimmt, ist es nie `.zugestimmt`: Ein Widerspruch genügt, um die
    Zustimmung aller zu verhindern (auch wenn bei anderen Nachbarn die Verständigung offen ist und auch
    wenn das Gericht die Zustimmung dann ersetzen kann). -/
theorem ein_widerspruch_genuegt (a : Aenderung) (v : Verstaendigung)
    (rest : List (Verstaendigung × Reaktion)) (heute : Tag) :
    ausgang a ((v, .widerspruch) :: rest) heute ≠ .zugestimmt := by
  unfold ausgang
  cases a.beeintraechtigungMoeglich with
  | nein => simp
  | offen => simp
  | ja =>
    have hw : alleZugestimmtW a.art ((v, .widerspruch) :: rest) heute = .nein := by
      unfold alleZugestimmtW
      simp only [List.foldl, zustimmungGiltW, Grundlagen.Wertung.Wertung.und]
      exact foldl_und_nein a.art rest heute
    rw [hw]
    cases ersetzbarW a <;> simp

/-- **Satz (vor Fristablauf bei Schädigung immer `zustimmungFehlt`, AP 177):** Ist Zustimmung nötig
    (`beeintraechtigungMoeglich = ja`) und liegt eine Schädigung vor (`keineSchaedigung = nein`), so
    liefert `ausgang` vor Ablauf der Zweimonatsfrist eines Schweigenden immer `zustimmungFehlt`, gleich wie
    dessen Wertung `beschreibungKlar` steht (auch bei `offen`). -/
theorem ausgang_vor_fristablauf_schaedigung (a : Aenderung) (v : Verstaendigung)
    (rest : List (Verstaendigung × Reaktion)) (heute : Tag)
    (hbm : a.beeintraechtigungMoeglich = .ja) (hks : a.keineSchaedigung = .nein)
    (hfr : heute.hoechstens (v.zugang.plusMonateRoh 2) = true) :
    ausgang a ((v, .still) :: rest) heute = .zustimmungFehlt := by
  have hz : zustimmungGiltW a.art v .still heute = .nein := by
    unfold zustimmungGiltW
    have hnf : fiktion a.art v none heute ≠ .zustimmungFingiert :=
      fiktion_nie_vor_fristablauf a.art v none heute hfr
    cases hf : fiktion a.art v none heute with
    | zustimmungFingiert => exact absurd hf hnf
    | verstaendigungOffen => simp [hfr]
    | _ => rfl
  have haz : alleZugestimmtW a.art ((v, .still) :: rest) heute = .nein := by
    unfold alleZugestimmtW
    simp only [List.foldl, hz, Grundlagen.Wertung.Wertung.und]
    exact foldl_und_nein a.art rest heute
  have he : ersetzbarW a = .nein := schaedigung_blockiert_immer a hks
  simp [ausgang, hbm, haz, he]

/-- Wer wesentlich und dauernd beeinträchtigt wäre (Abs 5 letzter Satz), muss trotz Schweigens nicht
    dulden. Das Modell gibt für diesen Fall `false` zurück (`darfOhneDuldung`). Beide Parameter sind
    `Bool` ohne Offen-Zustand; die Wertung `Aenderung.wesentlichUndDauernd` fließt hier nicht ein (die
    dreiwertige Fassung ist `ausgang`). -/
def darfOhneDuldung (fiktionGilt wesentlichUndDauernd : Bool) : Bool :=
  fiktionGilt && !wesentlichUndDauernd

/-- Wer wesentlich und dauernd beeinträchtigt wäre, muss nicht dulden, auch wenn die Fiktion gilt;
    sonst darf die Änderung auf die Fiktion gestützt werden. -/
theorem fiktion_wirkt_nicht_gegen_wesentliche :
    darfOhneDuldung true true = false ∧ darfOhneDuldung true false = true := by decide

/-! ## Einzelladestation und gemeinsame Ladeanlage (Abs 8) -/

/-- § 16 Abs 8: Wer an seinem Stellplatz eine einzelne Ladevorrichtung angebracht hat, muss deren
    Nutzung unterlassen, wenn (1) die gemeinsame Ladeanlage in Betrieb genommen ist, (2) die
    Eigentümergemeinschaft das auf Grundlage eines Beschlusses verlangt (`ja`, `nein` von `gesamt`
    Anteilen nach § 24 Abs 4), (3) die elektrische Versorgung durch die gemeinsame Anlage besser
    genützt werden kann und (4) seit der Errichtung der Einzelladestation mindestens fünf Jahre
    (60 Monate) vergangen sind. -/
def muss_unterlassen (gesamt ja nein : Nat) (gemeinsameAnlageInBetrieb besserGenuetzt : Bool)
    (monateSeitErrichtung : Nat) : Bool :=
  Beschluss.beschlossen gesamt ja nein && gemeinsameAnlageInBetrieb && besserGenuetzt &&
    60 ≤ monateSeitErrichtung

/-- Vor Ablauf von fünf Jahren nie, auch bei Beschluss, laufender Anlage und besserer Nutzung. -/
theorem einzelladestation_fuenf_jahre (g j n m : Nat) (a b : Bool) (hm : m < 60) :
    muss_unterlassen g j n a b m = false := by
  simp [muss_unterlassen, Nat.not_le.mpr hm]

/-- Nicht-Leerheit: Nach 61 Monaten, mit Beschluss (60 von 100 Anteilen, 40 dagegen), laufender Anlage und
    besserer Nutzung muss die Nutzung unterlassen werden; ohne Beschluss (40 zu 60) nicht. -/
theorem unterlassen_beispiele :
    muss_unterlassen 100 60 40 true true 61 = true ∧
    muss_unterlassen 100 40 60 true true 61 = false ∧
    muss_unterlassen 100 60 40 false true 61 = false := by decide

end AustrianLawLean.WEG.Aenderung
