import AustrianLawLean.WEG.Frist
import AustrianLawLean.WEG.Beschluss
import AustrianLawLean.Grundlagen.Wertung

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

Die Wertung „zumutbar“ (Abs 2 Z 3: dem Betroffenen bei billiger Abwägung aller Interessen zumutbar) ist seit AP 177 vom Typ
`Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`), früher `Bool := true`. Die Voreinstellung ist `offen`, nicht `ja`: Wer sie
nicht angibt, hat sie nicht entschieden. Sie zählt nur bei fremden Objekten (Z 3). `ersetzbarW` rechnet die Ersetzbarkeit nach
Kleene (`ja`, `nein`, `offen`); eine Bool-Funktion „ersetzbar“ gibt es nicht mehr, weil `false` bei offener Wertung wie „nicht ersetzbar“
gelesen würde. `zustimmung` und `ausgang` haben für den offenen Fall den Ausgang `erforderlichErsetzungOffen` beziehungsweise
`ersetzungOffen`. Steht schon bei offener Wertung fest, dass die Zustimmung ersetzbar ist (oder nicht), bleibt es dabei
(`ersetzbarW_bleibt`); vorgeführt sind beide Zweige (`zumutbar_offen_bleibt_ja`, `zumutbar_offen_bleibt_nein`).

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
  /-- Einrichtungen für Rundfunkempfang und digitale Dienstleistungen (Abs 2 Z 2). -/
  | rundfunkEmpfang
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

/-- § 16 Abs 2 Z 2 Satz 2: Für diese Änderungen darf die Zustimmung wegen der Inanspruchnahme
    allgemeiner Teile „jedenfalls“ nicht verweigert werden. Beim Rundfunkempfang nur, wenn der Anschluss
    an eine bestehende Einrichtung nicht möglich oder nicht zumutbar ist (`anschlussUnmoeglich`).
    Die steckerfertige Kleinsterzeugungsanlage am Balkon ist eine Photovoltaikanlage am Balkon im Sinn
    des Satzes; das ist Anwendung (Lehre), der Wortlaut nennt sie in Abs 2 nicht eigens. -/
def jedenfallsNichtVerweigerbar (a : Art) (anschlussUnmoeglich : Bool) : Bool :=
  match a with
  | .barrierefrei => true
  | .leitungenOderHeizung => true
  | .ladestation langsam => langsam
  | .pvAnlageBalkon => true
  | .pvSteckerfertig => true
  | .rundfunkEmpfang => anschlussUnmoeglich
  | _ => false

/-! ## Zustimmung (Abs 2) -/

/-- Eine geplante Änderung. Die Wertungen sind Parameter. Die Vorgaben beschreiben die unproblematische
    Änderung: keine Schädigung, keine fremden Objekte; nur die Möglichkeit einer
    Beeinträchtigung ist vorbelegt, damit ohne Angabe die Zustimmung verlangt wird. Die Wertung `zumutbar` ist seit AP 177 eine
    `Wertung` mit Voreinstellung `offen` (früher `true`). -/
structure Aenderung where
  art : Art
  /-- Abs 2 Satz 2: Eine Beeinträchtigung schutzwürdiger Interessen anderer Wohnungseigentümer ist
      möglich. -/
  beeintraechtigungMoeglich : Bool := true
  /-- Abs 2 Satz 3 Z 1: Keine Schädigung des Hauses, keine Beeinträchtigung schutzwürdiger Interessen
      (auch der äußeren Erscheinung), keine Gefahr für Personen oder Sachen. -/
  keineSchaedigung : Bool := true
  /-- Abs 2 Satz 3 Z 2: Allgemeine Teile der Liegenschaft werden in Anspruch genommen. -/
  allgemeineTeile : Bool := false
  /-- Z 2: Die Änderung entspricht der Übung des Verkehrs. -/
  uebungDesVerkehrs : Bool := false
  /-- Z 2: Die Änderung dient einem wichtigen Interesse des Wohnungseigentümers. -/
  wichtigesInteresse : Bool := false
  /-- Z 2 (Rundfunk): Der Anschluss an eine bestehende Einrichtung ist nicht möglich oder nicht
      zumutbar. -/
  anschlussUnmoeglich : Bool := false
  /-- Z 3: Wohnungseigentums- oder Zubehörobjekte anderer Wohnungseigentümer werden in Anspruch
      genommen. -/
  fremdeObjekte : Bool := false
  /-- Z 3: Die Änderung beeinträchtigt das Wohnungseigentum des Betroffenen wesentlich und dauernd. -/
  wesentlichUndDauernd : Bool := false
  /-- Z 3: Die Änderung ist dem Betroffenen bei billiger Abwägung aller Interessen zumutbar (Wertung; Voreinstellung `offen`,
      nicht entschieden; zählt nur bei fremden Objekten). -/
  zumutbar : Grundlagen.Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- Z 3 als Wertung: ohne fremde Objekte `ja`; sonst `nein` bei wesentlicher und dauernder Beeinträchtigung, sonst die Wertung
    `zumutbar`. -/
def z3Wertung (a : Aenderung) : Grundlagen.Wertung.Wertung :=
  if a.fremdeObjekte then (if a.wesentlichUndDauernd then .nein else a.zumutbar) else .ja

/-- § 16 Abs 2 Satz 3: Die Zustimmung darf nicht verweigert werden und kann gerichtlich ersetzt werden,
    wenn Z 1 (keine Schädigung), Z 2 (bei allgemeinen Teilen: Übung des Verkehrs, wichtiges Interesse
    oder eine der „jedenfalls“-Änderungen) und Z 3 (bei fremden Objekten: nicht wesentlich und dauernd
    beeinträchtigend und zumutbar) erfüllt sind.

    **Ehrlicher Ergebnistyp (AP 177):** Die Ersetzbarkeit der Zustimmung als `Wertung`: Kleene-„und“ aus Z 1 und Z 2 (Tatsachen) und
    Z 3 (mit der Wertung `zumutbar`). `offen` heißt: Z 1 und Z 2 stehen fest und Z 3 hängt an der nicht entschiedenen Wertung. -/
def ersetzbarW (a : Aenderung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und
    (Grundlagen.Wertung.Wertung.ofBool (a.keineSchaedigung &&
      (!a.allgemeineTeile || a.uebungDesVerkehrs || a.wichtigesInteresse ||
        jedenfallsNichtVerweigerbar a.art a.anschlussUnmoeglich)))
    (z3Wertung a)

/-- **Satz (bestimmt bleibt bestimmt):** Steht die Ersetzbarkeit schon bei offener Wertung `zumutbar` fest (`ja` oder `nein`), so
    bleibt es bei jeder Entscheidung der Wertung dabei. Die Wertung muss dann nicht entschieden werden. -/
theorem ersetzbarW_bleibt (a : Aenderung) (w : Grundlagen.Wertung.Wertung) (h : a.zumutbar = .offen)
    (hb : ersetzbarW a ≠ .offen) : ersetzbarW { a with zumutbar := w } = ersetzbarW a := by
  have hm : Grundlagen.Wertung.Wertung.Verfeinert (ersetzbarW a) (ersetzbarW { a with zumutbar := w }) := by
    unfold ersetzbarW
    apply Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
    unfold z3Wertung
    simp only [h]
    split
    · split
      · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
      · exact Grundlagen.Wertung.Wertung.offen_verfeinert _
    · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  exact (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hm hb).symm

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
  /-- Die Zustimmung aller anderen ist nötig; ob sie ersetzbar ist, hängt an der nicht entschiedenen Wertung `zumutbar` (AP 177):
      Z 1 und Z 2 stehen fest, Z 3 ist offen. -/
  | erforderlichErsetzungOffen
  deriving DecidableEq, Repr

/-- § 16 Abs 2 Satz 2 und 3. Bei offener Wertung `zumutbar` (und sonst erfüllten Voraussetzungen) `erforderlichErsetzungOffen`. -/
def zustimmung (a : Aenderung) : Zustimmung :=
  if !a.beeintraechtigungMoeglich then .nichtErforderlich
  else match ersetzbarW a with
    | .ja => .erforderlichErsetzbar
    | .nein => .erforderlichVerweigerbar
    | .offen => .erforderlichErsetzungOffen

/-- Eine Ladestation für ein Elektrofahrzeug an einem Abstellplatz, die allgemeine Teile (Leitung durch
    die Garage) in Anspruch nimmt, schädigt nichts: Wenn sie zum Langsamladen ist, ist die Zustimmung
    ersetzbar. Ist sie zum Schnellladen und weder üblich noch wichtig, nicht. -/
theorem wallbox_ersetzbar :
    zustimmung { art := .ladestation true, allgemeineTeile := true } = .erforderlichErsetzbar ∧
    zustimmung { art := .ladestation false, allgemeineTeile := true } = .erforderlichVerweigerbar ∧
    zustimmung { art := .ladestation false, allgemeineTeile := true, wichtigesInteresse := true }
      = .erforderlichErsetzbar ∧
    zustimmung { art := .sonstige, beeintraechtigungMoeglich := false } = .nichtErforderlich := by decide

/-- **Beispiel (offene Wertung, AP 177):** Eine Änderung nimmt Wohnungseigentumsobjekte anderer in Anspruch (Z 3), beeinträchtigt nicht
    wesentlich und dauernd, schädigt nichts. Die Zumutbarkeit ist die Wertung: `ja` ergibt „ersetzbar“, `nein` „verweigerbar“, bleibt
    sie `offen`, ergibt sich `erforderlichErsetzungOffen` (und `ersetzbarW` ist `offen`). -/
theorem zumutbar_offen_beispiel :
    let a : Aenderung := { art := .sonstige, fremdeObjekte := true }
    zustimmung { a with zumutbar := .ja } = .erforderlichErsetzbar ∧
    zustimmung { a with zumutbar := .nein } = .erforderlichVerweigerbar ∧
    zustimmung a = .erforderlichErsetzungOffen ∧ ersetzbarW a = .offen := by decide

/-- **Beispiel (was bei offener Wertung feststeht, AP 177):** Beeinträchtigt die Änderung das Wohnungseigentum des Betroffenen
    wesentlich und dauernd (Z 3) oder schädigt sie (Z 1), ist die Zustimmung nicht ersetzbar, gleich wie die Zumutbarkeit ausfällt:
    Bei offener Wertung steht das Ergebnis `nein` schon fest und bleibt bei jeder Entscheidung (`ersetzbarW_bleibt`). -/
theorem zumutbar_offen_bleibt_nein :
    let a : Aenderung := { art := .sonstige, fremdeObjekte := true, wesentlichUndDauernd := true }
    ersetzbarW a = .nein ∧ ersetzbarW { a with zumutbar := .ja } = .nein ∧ ersetzbarW { a with zumutbar := .nein } = .nein ∧
    zustimmung a = .erforderlichVerweigerbar ∧
    ersetzbarW { a with keineSchaedigung := false, wesentlichUndDauernd := false } = .nein := by decide

/-- **Beispiel (was bei offener Wertung feststeht, `ja`-Zweig, AP 177):** Betrifft die Änderung keine fremden Objekte (und schädigt sie nicht),
    ist die Zustimmung ersetzbar, gleich wie die Wertung `zumutbar` ausfällt; sie zählt nur bei fremden Objekten (Z 3). Bei offener Wertung
    steht das Ergebnis `ja` schon fest und bleibt bei jeder Entscheidung (`ersetzbarW_bleibt`). -/
theorem zumutbar_offen_bleibt_ja :
    let a : Aenderung := { art := .sonstige }
    ersetzbarW a = .ja ∧ ersetzbarW { a with zumutbar := .ja } = .ja ∧ ersetzbarW { a with zumutbar := .nein } = .ja ∧
    zustimmung a = .erforderlichErsetzbar := by decide

/-- `ersetzbarW_bleibt` auf das Beispiel angewendet (Nicht-Leerheit der Annahmen: offene Wertung, Ergebnis nicht offen). -/
example : ersetzbarW { art := .sonstige, zumutbar := .nein } = ersetzbarW { art := .sonstige } :=
  ersetzbarW_bleibt { art := .sonstige } .nein rfl (by decide)

example : ersetzbarW { art := .sonstige, fremdeObjekte := true, wesentlichUndDauernd := true, zumutbar := .ja } =
    ersetzbarW { art := .sonstige, fremdeObjekte := true, wesentlichUndDauernd := true, zumutbar := .offen } :=
  ersetzbarW_bleibt { art := .sonstige, fremdeObjekte := true, wesentlichUndDauernd := true, zumutbar := .offen } .ja rfl
    (by decide)

/-- Die steckerfertige Balkon-PV nimmt allgemeine Teile in Anspruch (Balkon, Außenwand): Die Zustimmung
    ist trotzdem ersetzbar, weil sie eine Photovoltaikanlage am Balkon ist (Abs 2 Z 2). -/
theorem pv_steckerfertig_ersetzbar :
    zustimmung { art := .pvSteckerfertig, allgemeineTeile := true } = .erforderlichErsetzbar := by decide

/-- Die „jedenfalls“-Änderungen bringen nur den Vorteil bei Z 2: Eine Schädigung (Z 1) hebt die
    Ersetzbarkeit trotzdem auf. -/
theorem schaedigung_blockiert_immer (a : Aenderung) (h : a.keineSchaedigung = false) :
    ersetzbarW a = .nein := by
  simp [ersetzbarW, h, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]

/-- Langsamladen ist, wenn nichts schädigt und keine fremden Objekte betroffen sind, immer ersetzbar:
    Übung oder wichtiges Interesse brauchen die Ladestation nicht. -/
theorem langsamladen_immer_ersetzbar (a : Aenderung) (hart : a.art = .ladestation true)
    (hs : a.keineSchaedigung = true) (hf : a.fremdeObjekte = false) : ersetzbarW a = .ja := by
  simp [ersetzbarW, z3Wertung, hart, hs, hf, jedenfallsNichtVerweigerbar, Grundlagen.Wertung.Wertung.und,
    Grundlagen.Wertung.Wertung.ofBool]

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

/-- Die Verständigung eines anderen Wohnungseigentümers. -/
structure Verstaendigung where
  /-- Durch Übersendung auf die in § 24 Abs 5 bestimmte Weise (an die Anschrift seines Objekts oder die
      bekannt gegebene Zustellanschrift). -/
  uebersandt : Bool := true
  /-- Die geplante Änderung ist klar und verständlich beschrieben. -/
  beschreibungKlar : Bool := true
  /-- Die Rechtsfolgen des Unterbleibens eines Widerspruchs sind genannt. -/
  rechtsfolgenGenannt : Bool := true
  /-- Tag des Zugangs. -/
  zugang : Tag
  deriving DecidableEq, Repr

/-- Ein Widerspruch. -/
structure Widerspruch where
  /-- Tag der Übermittlung an den Änderungswilligen. -/
  tag : Tag
  /-- Auf Papier oder in dauerhaft speicherbarer elektronischer Form übermittelt. -/
  formgerecht : Bool := true
  deriving DecidableEq, Repr

/-- Stand der Zustimmung eines Wohnungseigentümers nach Abs 5. -/
inductive Fiktion where
  /-- Die Änderung gehört nicht zu den Fällen des Abs 5. -/
  | nichtAnwendbar
  /-- Die Verständigung genügt nicht (nicht übersandt, nicht klar beschrieben oder ohne Hinweis auf
      die Rechtsfolgen): die Frist beginnt nicht. -/
  | verstaendigungMangelhaft
  /-- Ein rechtzeitiger, formgerechter Widerspruch liegt vor. -/
  | widersprochen
  /-- Die Frist von zwei Monaten läuft noch. -/
  | fristLaeuft
  /-- Die Zustimmung gilt als erteilt. -/
  | zustimmungFingiert
  deriving DecidableEq, Repr

/-- § 16 Abs 5 Satz 1 bis 3: `heute` ist der Tag der Beurteilung (nicht vor dem Zugang; für `heute` vor
    `v.zugang` meldet das Modell ebenfalls `.fristLaeuft`). Ein verspäteter oder formloser Widerspruch
    zählt nicht. -/
def fiktion (art : Art) (v : Verstaendigung) (w : Option Widerspruch) (heute : Tag) : Fiktion :=
  if !fiktionsfaehig art then .nichtAnwendbar
  else if !(v.uebersandt && v.beschreibungKlar && v.rechtsfolgenGenannt) then .verstaendigungMangelhaft
  else
    let wirksam := match w with
      | some w => w.formgerecht && innerhalb v.zugang w.tag 2
      | none => false
    if wirksam then .widersprochen
    else if heute.hoechstens (v.zugang.plusMonateRoh 2) then .fristLaeuft
    else .zustimmungFingiert

/-- Die Verständigung kam am 10. Jänner 2027 an. -/
def zugangJaenner : Verstaendigung := { zugang := ⟨2027, 1, 10⟩ }

/-- Wallbox (Langsamladen) und Verständigung am 10. Jänner 2027: Ohne Widerspruch läuft die Frist bis
    zum 10. März 2027; danach gilt die Zustimmung als erteilt. Ein Widerspruch am 9. März ist
    rechtzeitig (der verspätete am 11. März steht in `widerspruch_zu_spaet`). -/
theorem wallbox_fiktion :
    fiktion (.ladestation true) zugangJaenner none ⟨2027, 3, 10⟩ = .fristLaeuft ∧
    fiktion (.ladestation true) zugangJaenner none ⟨2027, 3, 11⟩ = .zustimmungFingiert ∧
    fiktion (.ladestation true) zugangJaenner (some { tag := ⟨2027, 3, 9⟩ }) ⟨2027, 3, 11⟩
      = .widersprochen := by decide

/-- Ein Widerspruch nach Ablauf der zwei Monate oder ohne Papier oder dauerhaft speicherbare Form
    hindert die Fiktion nicht. -/
theorem widerspruch_zu_spaet :
    fiktion (.ladestation true) zugangJaenner (some { tag := ⟨2027, 3, 11⟩ }) ⟨2027, 3, 12⟩
      = .zustimmungFingiert ∧
    fiktion (.ladestation true) zugangJaenner (some { tag := ⟨2027, 2, 1⟩, formgerecht := false })
      ⟨2027, 3, 12⟩ = .zustimmungFingiert := by decide

/-- Ohne ordnungsgemäße Verständigung läuft keine Frist: Fehlt der Hinweis auf die Rechtsfolgen oder
    die Übersendung, gilt auch nach Jahren nichts. -/
theorem verstaendigung_mangel :
    fiktion (.ladestation true) { zugangJaenner with rechtsfolgenGenannt := false } none ⟨2030, 1, 1⟩
      = .verstaendigungMangelhaft ∧
    fiktion (.ladestation true) { zugangJaenner with uebersandt := false } none ⟨2030, 1, 1⟩
      = .verstaendigungMangelhaft ∧
    fiktion (.ladestation true) { zugangJaenner with beschreibungKlar := false } none ⟨2030, 1, 1⟩
      = .verstaendigungMangelhaft := by decide

/-- Schnellladen und alle anderen Änderungen haben keine Fiktion. -/
theorem schnellladen_keine_fiktion :
    fiktion (.ladestation false) zugangJaenner none ⟨2030, 1, 1⟩ = .nichtAnwendbar ∧
    fiktion .sonstige zugangJaenner none ⟨2030, 1, 1⟩ = .nichtAnwendbar := by decide

/-- Wer rechtzeitig und formgerecht widerspricht, dessen Zustimmung gilt nie als erteilt, wann auch
    immer man fragt. -/
theorem widerspruch_verhindert_fiktion (art : Art) (v : Verstaendigung) (w : Widerspruch) (heute : Tag)
    (hw : w.formgerecht = true) (hz : innerhalb v.zugang w.tag 2 = true) :
    fiktion art v (some w) heute ≠ .zustimmungFingiert := by
  unfold fiktion
  simp only [hw, hz, Bool.and_self]
  split <;> (try split) <;> simp

/-- Eine Fiktion tritt nie ein, solange die Frist läuft: Wer vor dem Ablauf fragt, bekommt nie
    „Zustimmung gilt“. -/
theorem fiktion_nie_vor_fristablauf (art : Art) (v : Verstaendigung) (w : Option Widerspruch) (heute : Tag)
    (h : heute.hoechstens (v.zugang.plusMonateRoh 2) = true) :
    fiktion art v w heute ≠ .zustimmungFingiert := by
  unfold fiktion
  simp only [h]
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

/-- Die Zustimmung eines Wohnungseigentümers gilt: ausdrücklich oder durch Fiktion. Ein Widerspruch
    zählt als Verweigerung. Das gilt nur für die Zustimmung als solche, nicht dafür, dass ein
    wesentlich und dauernd Beeinträchtigter dulden müsste (Abs 5 letzter Satz). -/
def zustimmungGilt (art : Art) (v : Verstaendigung) (r : Reaktion) (heute : Tag) : Bool :=
  match r with
  | .zugestimmt => true
  | .widerspruch => false
  | .still => fiktion art v none heute = .zustimmungFingiert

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
  /-- Es fehlt Zustimmung; ob das Gericht sie ersetzen kann, hängt an der nicht entschiedenen Wertung `zumutbar` (AP 177). -/
  | ersetzungOffen
  deriving DecidableEq, Repr

/-- Zusammenfassung aller anderen Wohnungseigentümer: Jeder hat eine Verständigung (`v`) und eine
    Reaktion. -/
def ausgang (a : Aenderung) (andere : List (Verstaendigung × Reaktion)) (heute : Tag) : Ausgang :=
  match zustimmung a with
  | .nichtErforderlich => .ohneZustimmung
  | _ =>
    if andere.all (fun p => zustimmungGilt a.art p.1 p.2 heute) then .zugestimmt
    else match ersetzbarW a with
      | .ja => .gerichtlicheErsetzungMoeglich
      | .nein => .zustimmungFehlt
      | .offen => .ersetzungOffen

/-- Eine Wallbox ohne Schädigung mit zwei Nachbarn: Einer stimmt zu, der andere schweigt zwei Monate:
    die Zustimmung aller gilt. Widerspricht der andere, bleibt der Weg zum Gericht. -/
theorem wallbox_ausgang :
    ausgang { art := .ladestation true, allgemeineTeile := true }
      [(zugangJaenner, .zugestimmt), (zugangJaenner, .still)] ⟨2027, 3, 11⟩ = .zugestimmt ∧
    ausgang { art := .ladestation true, allgemeineTeile := true }
      [(zugangJaenner, .zugestimmt), (zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩
      = .gerichtlicheErsetzungMoeglich ∧
    ausgang { art := .ladestation true, allgemeineTeile := true }
      [(zugangJaenner, .zugestimmt), (zugangJaenner, .still)] ⟨2027, 3, 10⟩
      = .gerichtlicheErsetzungMoeglich ∧
    ausgang { art := .ladestation false, allgemeineTeile := true }
      [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .zustimmungFehlt := by decide

/-- **Beispiel (AP 177):** Bei fremden Objekten und offener Zumutbarkeit fehlt einem Widerspruch gegenüber die Zustimmung, und ob das
    Gericht sie ersetzt, ist offen (`ersetzungOffen`); mit `ja` wäre es `gerichtlicheErsetzungMoeglich`, mit `nein` `zustimmungFehlt`. -/
theorem ausgang_zumutbar_offen :
    let a : Aenderung := { art := .sonstige, fremdeObjekte := true }
    ausgang a [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .ersetzungOffen ∧
    ausgang { a with zumutbar := .ja } [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .gerichtlicheErsetzungMoeglich ∧
    ausgang { a with zumutbar := .nein } [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .zustimmungFehlt := by decide

/-- Fehlt auch nur einer, der zustimmt, ist es nie `.zugestimmt`: Ein Widerspruch genügt, um die
    Zustimmung aller zu verhindern (auch wenn das Gericht sie dann ersetzen kann). -/
theorem ein_widerspruch_genuegt (a : Aenderung) (v : Verstaendigung)
    (rest : List (Verstaendigung × Reaktion)) (heute : Tag) :
    ausgang a ((v, .widerspruch) :: rest) heute ≠ .zugestimmt := by
  unfold ausgang
  split
  · simp
  · split
    · rename_i h2
      simp [zustimmungGilt] at h2
    · split <;> simp

/-- Wer wesentlich und dauernd beeinträchtigt wäre (Abs 5 letzter Satz), muss trotz Schweigens nicht
    dulden. Das Modell gibt für diesen Fall `false` zurück (`darfOhneDuldung`). -/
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
