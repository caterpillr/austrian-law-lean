import AustrianLawLean.Grundlagen.Wertung

/-!
# Markenverletzung: Verbotsrecht, Erschöpfung, Ansprüche (§§ 10, 10a, 10b, 51, 53 MSchG 1970)

Das Markenschutzgesetz 1970 (Gesetzesnummer 10002180) heißt im RIS „MSchG“; das Verzeichnis `MSchG/`
gehört schon dem Mutterschutzgesetz, deshalb liegt dieses Modul unter `MarkSchG/`.

Fassung: RIS, MSchG (Gesetzesnummer `10002180`): geltende Fassung am 4. Dezember 2026. § 10 (`NOR40209564`), § 10a (`NOR40209565`), § 10b
(`NOR12041058`), § 51 (`NOR40209584`), § 53 (`NOR12041092`).

Zitate:
* **§ 10 Abs 1 MSchG:** „Vorbehaltlich der Wahrung älterer Rechte gewährt die eingetragene Marke ihrem
  Inhaber das ausschließliche Recht, Dritten zu verbieten, ohne seine Zustimmung im geschäftlichen
  Verkehr 1. ein mit der Marke gleiches Zeichen für Waren oder Dienstleistungen zu benutzen (§ 10a), die
  mit denjenigen gleich sind, für die die Marke eingetragen ist; 2. ein mit der Marke gleiches oder
  ähnliches Zeichen für gleiche oder ähnliche Waren oder Dienstleistungen zu benutzen (§ 10a), wenn
  dadurch für das Publikum die Gefahr von Verwechslungen besteht, die die Gefahr einschließt, daß das
  Zeichen mit der Marke gedanklich in Verbindung gebracht wird.“
* **§ 10 Abs 2 MSchG:** „Der Inhaber einer eingetragenen Marke hat auch das Recht, Dritten zu verbieten,
  ohne seine Zustimmung im geschäftlichen Verkehr ein mit der Marke gleiches oder ihr ähnliches Zeichen
  für Waren oder Dienstleistungen zu benutzen (§ 10a), unabhängig davon, ob diese Waren oder
  Dienstleistungen gleich oder ähnlich oder nicht ähnlich sind mit denjenigen, für die die Marke
  eingetragen ist, wenn diese im Inland bekannt ist und die Benutzung des Zeichens die
  Unterscheidungskraft oder die Wertschätzung der Marke ohne rechtfertigenden Grund in unlauterer Weise
  ausnutzt oder beeinträchtigt. Die Bekanntheit der älteren Marke muss spätestens am Tag der Anmeldung
  der jüngeren Marke, gegebenenfalls am prioritäts- oder zeitrangbegründenden Tag, oder im
  Entstehungszeitpunkt des jüngeren sonstigen Kennzeichenrechts vorgelegen sein.“
* **§ 10a MSchG:** „Als Benutzung eines Zeichens zur Kennzeichnung einer Ware oder Dienstleistung wird
  insbesondere angesehen: 1. das Zeichen auf Waren, auf deren Verpackung oder auf Gegenständen, an denen
  die Dienstleistung ausgeführt wird oder ausgeführt werden soll, anzubringen; 2. unter dem Zeichen Waren
  anzubieten, in den Verkehr zu bringen oder zu den genannten Zwecken zu besitzen oder unter dem Zeichen
  Dienstleistungen anzubieten oder zu erbringen; 3. Waren unter dem Zeichen einzuführen oder auszuführen;
  4. das Zeichen als Handelsnamen oder Unternehmensbezeichnung oder als Teil von solchen zu benutzen; 5.
  das Zeichen in den Geschäftspapieren, in Ankündigungen oder in der Werbung zu benutzen; 6. das Zeichen
  in der vergleichenden Werbung in einer den Bestimmungen des Bundesgesetzes gegen den unlauteren
  Wettbewerb, BGBl. Nr. 448/1984, in der jeweils geltenden Fassung, zur Umsetzung der Richtlinie
  2006/114/EG über irreführende und vergleichende Werbung, ABl. Nr. L 376 vom 27.12.2006 S. 21,
  zuwiderlaufenden Weise zu benutzen.“
* **§ 10b MSchG:** „Die Marke gewährt ihrem Inhaber nicht das Recht, einem Dritten zu verbieten, die
  Marke für Waren zu benutzen, die unter dieser Marke von ihrem Inhaber oder mit seiner Zustimmung im
  EWR in den Verkehr gebracht worden sind.“ (Abs 1) „Abs. 1 findet keine Anwendung, wenn berechtigte
  Gründe es rechtfertigen, daß der Inhaber sich dem weiteren Vertrieb der Waren widersetzt,
  insbesondere wenn der Zustand der Waren nach ihrem Inverkehrbringen verändert oder verschlechtert
  ist.“ (Abs 2)
* **§ 51 Abs 1 MSchG:** „Wer in einer der ihm aus einer Marke zustehenden Befugnisse verletzt wird oder
  eine solche Verletzung zu besorgen hat, kann auf Unterlassung klagen.“
* **§ 53 Abs 1 bis 3 MSchG:** „Der durch unbefugte Benutzung einer Marke Verletzte hat gegen den
  Verletzer Anspruch auf ein angemessenes Entgelt.“ „Bei schuldhafter Markenverletzung kann der
  Verletzte anstelle des angemessenen Entgelts 1. Schadenersatz einschließlich des ihm entgangenen
  Gewinnes oder 2. die Herausgabe des Gewinnes, den der Verletzer durch die Markenverletzung erzielt
  hat, verlangen.“ „Unabhängig vom Nachweis eines Schadens kann der Verletzte das Doppelte des ihm nach
  Abs. 1 gebührenden Entgelts begehren, sofern die Markenverletzung auf grober Fahrlässigkeit oder
  Vorsatz beruht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

§ 10 Abs 2 bis 3 und § 10a gelten in dieser Fassung seit 14. Jänner 2019 (§ 81c Abs 1). `istBenutzung` hat keine Datumsgrenze: Für
Benutzungen davor sagt das Modul nichts Verlässliches.

## Rechtsprechung

Abfrage `ris.py judikatur "MSchG §10" --gericht Justiz` (109 Treffer, 10 gezeigt). Nur was im Wortlaut
steht:
* **RS0127999 (OGH):** »Das Vorliegen einer Markenverletzung durch Werbung im Internet setzt einen über
  die bloße Abrufbarkeit einer Website hinausgehenden Inlandsbezug voraus.« Im Modell der Parameter
  `geschaeftlichInland` bei der Benutzung.
* **RS0120365 (OGH):** »Ebenso wie bei identischer Verwendung des bekannten Kennzeichens die
  Unlauterkeit häufig zu vermuten sein wird, liegt es auch bei Verwendung eines der bekannten Marke
  ähnlichen Zeichens nahe, unlautere Motive zu vermuten, da die Möglichkeit einer Rufausbeutung auf der
  Hand liegt.« Das Modell hat die Unlauterkeit (Ausnutzen oder Beeinträchtigen ohne rechtfertigenden
  Grund) als Wertungsparameter `ausnutzungOderBeeintraechtigung`; die Beweisverteilung ist nicht
  modelliert.

## Befunde

* **Doppelidentität braucht keine Verwechslungsgefahr (`doppelidentitaet_ohne_verwechslung`):** Gleiches
  Zeichen für gleiche Waren ist nach § 10 Abs 1 Z 1 verboten, auch wenn das Publikum nicht verwechselt
  (und auch bei offener Verwechslungsgefahr).
* **Die bekannte Marke schützt über die Warenähnlichkeit hinaus
  (`bekannte_marke_auch_bei_unaehnlichen_waren`):** § 10 Abs 2 verlangt Bekanntheit im Inland und das
  Ausnutzen oder Beeinträchtigen ohne rechtfertigenden Grund, nicht ähnliche Waren.
* **Erschöpfung (`erschoepfung_geht_vor`):** Wurden die Waren vom Inhaber oder mit seiner Zustimmung im
  EWR in Verkehr gebracht, gibt es kein Verbot, außer berechtigte Gründe sprechen für den Widerstand
  gegen den weiteren Vertrieb (§ 10b Abs 2).
* **Verschulden staffelt das Entgelt (`entgelt_monoton_im_verschulden`):** Ohne Schadensnachweis bis zum
  Doppelten des angemessenen Entgelts, aber nur bei grober Fahrlässigkeit oder Vorsatz (§ 53 Abs 3);
  das einfache Entgelt (Abs 1) gebührt auch ohne Verschulden.

**Annahmen:** Ob Zeichen oder Waren gleich oder ähnlich sind, gibt `Grad` vor; ob Verwechslungsgefahr
besteht, ob die Marke im Inland bekannt ist, ob die Benutzung „ohne rechtfertigenden Grund in unlauterer
Weise“ ausnutzt oder beeinträchtigt und ob berechtigte Gründe nach § 10b Abs 2 vorliegen, sind
Wertungsparameter (`Grundlagen.Wertung.Wertung`, Voreinstellung `offen`). Der Tatbestand wird nur geprüft,
wenn im geschäftlichen Verkehr ohne Zustimmung des Inhabers benutzt wird und Inlandsbezug besteht. Die
Wahrung älterer Rechte ist nicht modelliert.

## Wertungen (AP 177)

Die vier Wertungsfelder von `Benutzung` sind `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) mit
Voreinstellung `offen`: `verwechslungsgefahr` (§ 10 Abs 1 Z 2), `bekannt` (§ 10 Abs 2),
`ausnutzungOderBeeintraechtigung` (§ 10 Abs 2) und `berechtigteGruende` (§ 10b Abs 2).

`verbot` liefert bei offenen Wertungen auf dem Prüfpfad eigene Offen-Ausgänge (`erschoepfungOffen`,
`verwechslungsgefahrOffen`, `bekannteMarkeOffen`, `tatbestandOffen`), nie still
`keinVerbotNachDiesenTatbestaenden`, `erschoepft` oder einen Verbotsgrund. `hatVerbotsrecht` hat den Typ
`Grundlagen.Wertung.Wertung` und verknüpft die Voraussetzungen nach Kleene (`Benutzung.tatbestandW`): So
steht `hatVerbotsrecht = ja` bei bekannter Marke mit Ausnutzung schon fest, auch wenn
`verwechslungsgefahr = offen` den genauen ersten Tatbestand in `verbot` (`verwechslungsgefahrOffen`) noch
offenlässt; umgekehrt steht `hatVerbotsrecht = nein` bei verschiedenem Zeichen fest, auch wenn
`berechtigteGruende` offen ist. Beide Funktionen sind monoton und erhalten bestimmte Ergebnisse bei jeder
Verfeinerung (`verbot_bestimmt_bleibt`, `hatVerbotsrecht_mono`, `hatVerbotsrecht_bestimmt_bleibt`).

**Verbleibende `Bool`-Felder und ihre Voreinstellungsrichtung:**
* `Benutzung.geschaeftlichInland : Bool := true` (Parameter zu § 10 Abs 1: geschäftlicher Verkehr im Inland.
  RS0127999 verlangt bei Werbung im Internet einen „über die bloße Abrufbarkeit einer Website
  hinausgehenden Inlandsbezug“; ob ein solcher Bezug vorliegt, ist nach dieser Lesart eine Wertung
  (Auslegung, nicht Wortlaut des Rechtssatzes) und gehört auf `Grundlagen.Wertung.Wertung`, hier aber noch
  nicht umgestellt. Voreinstellung `true` = streng gegen den Dritten, die Verletzungsprüfung im
  geschäftlichen Verkehr im Inland wird ausgelöst).
* `Benutzung.zugestimmt : Bool := false` (Tatsachenparameter zu § 10 Abs 1; Voreinstellung `false` = streng
  gegen den Dritten, es wird keine Zustimmung des Markeninhabers angenommen).
* `Benutzung.imEwrInVerkehrGebracht : Bool := false` (Tatsachenparameter zu § 10b Abs 1; Voreinstellung
  `false` = streng gegen den Dritten, es wird keine Erschöpfung angenommen).
* Funktionsparameter ohne Voreinstellung: `istBenutzung` (`uwgWidrig`), `unterlassungsklage` (`verletzt`,
  `verletzungZuBesorgen`), `ansprueche` (`unbefugt`).

## Nicht modelliert

* § 10 Abs 2a bis 6 (Transit, Kennzeichnungsmittel, Schranken wie Namensgebrauch, beschreibende
  Angaben, Hinweis auf Ersatzteile, Abs 3), § 10 Abs 2 Satz 2 (Zeitpunkt der Bekanntheit; im Modell
  Teil der Wertung `bekannt`), § 12 (Name, Firma), der Bezug zu UWG § 9 (siehe `UWG.Ansprueche`).
* Die Höhe des angemessenen Entgelts (Parameter in Cent), § 53 Abs 4 und 5 (Entschädigung, Haftung zur
  ungeteilten Hand), die Ansprüche nach §§ 54 ff, einstweilige Verfügung (§ 56), Verjährung, der
  Anspruch auf Unterlassung im Einzelnen (§ 51 Abs 2: Anspruchsberechtigte nach § 30a).

* @nicht-modelliert 10002180/p51/abs2: Ansprüche eines Berechtigten nach § 30a; dieses Paket rechnet § 30a nicht
* @nicht-modelliert 10002180/p53/abs4: Entschädigung für immaterielle Nachteile, Ermessen nach den Umständen des Falles
* @nicht-modelliert 10002180/p53/abs5: Solidarhaftung mehrerer Verpflichteter, keine Anspruchsvoraussetzung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 10a, 10b, 51, 53 MSchG 1970, OGH RS0127999, RS0120365 | `doppelidentitaet_ohne_verwechslung`, `bekannte_marke_auch_bei_unaehnlichen_waren`, `erschoepfung_geht_vor`, `entgelt_monoton_im_verschulden`, `verbot_bestimmt_bleibt`, `hatVerbotsrecht_bestimmt_bleibt` (verbleibende `Bool`: Parameter `MarkSchG.Verletzung.Benutzung.geschaeftlichInland` `true` — RS0127999 verlangt bei Werbung im Internet einen »über die bloße Abrufbarkeit einer Website hinausgehenden Inlandsbezug«; dessen Einordnung als Wertung ist Auslegung und noch nicht umgestellt — sowie Tatsachenparameter `MarkSchG.Verletzung.Benutzung.zugestimmt` und `MarkSchG.Verletzung.Benutzung.imEwrInVerkehrGebracht` `false` = streng gegen den Dritten)

namespace AustrianLawLean.MarkSchG.Verletzung

/-- Vergleich von Zeichen und Waren, in drei Stufen. -/
inductive Grad where
  /-- Gleich. -/
  | gleich
  /-- Ähnlich (aber nicht gleich). -/
  | aehnlich
  /-- Weder gleich noch ähnlich. -/
  | verschieden
  deriving DecidableEq, Repr

/-- Der Sachverhalt der Benutzung eines Zeichens durch einen Dritten. Die vier Wertungen sind
    `Grundlagen.Wertung.Wertung` mit Voreinstellung `offen`; die drei Tatsachen-`Bool` haben benannte
    Voreinstellungen (siehe Modulkopf). -/
structure Benutzung where
  /-- Im geschäftlichen Verkehr, im Inland (RS0127999 verlangt bei Werbung im Internet einen „über die
      bloße Abrufbarkeit einer Website hinausgehenden Inlandsbezug“; die Einordnung dieses Bezugs als
      Wertung ist Auslegung, hier steht noch ein `Bool`; Voreinstellung `true` = streng gegen den
      Dritten). -/
  geschaeftlichInland : Bool := true
  /-- Mit Zustimmung des Markeninhabers (Tatsachenparameter, Voreinstellung `false` = streng gegen den
      Dritten). -/
  zugestimmt : Bool := false
  /-- Zeichen im Vergleich zur Marke (§ 10 Abs 1 Z 1: gleich; Z 2 und Abs 2: gleich oder ähnlich). -/
  zeichen : Grad
  /-- Waren oder Dienstleistungen im Vergleich zum Verzeichnis der Marke. -/
  waren : Grad
  /-- § 10 Abs 1 Z 2: Gefahr von Verwechslungen, einschließlich gedanklicher Verbindung (Wertung,
      Voreinstellung `offen`). -/
  verwechslungsgefahr : Grundlagen.Wertung.Wertung := .offen
  /-- § 10 Abs 2: die Marke ist im Inland bekannt, zum maßgeblichen Zeitpunkt (Wertung, Voreinstellung
      `offen`). -/
  bekannt : Grundlagen.Wertung.Wertung := .offen
  /-- § 10 Abs 2: nutzt die Unterscheidungskraft oder Wertschätzung ohne rechtfertigenden Grund in
      unlauterer Weise aus oder beeinträchtigt sie (Wertung, Voreinstellung `offen`). -/
  ausnutzungOderBeeintraechtigung : Grundlagen.Wertung.Wertung := .offen
  /-- § 10b Abs 1: die Waren wurden vom Inhaber oder mit seiner Zustimmung im EWR in Verkehr gebracht
      (Tatsachenparameter, Voreinstellung `false` = streng gegen den Dritten). -/
  imEwrInVerkehrGebracht : Bool := false
  /-- § 10b Abs 2: berechtigte Gründe für den Widerstand gegen den weiteren Vertrieb, etwa veränderter
      oder verschlechterter Zustand (Wertung, Voreinstellung `offen`). -/
  berechtigteGruende : Grundlagen.Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Benutzung`: `b'` verfeinert `b`, wenn die vier Wertungen verfeinert werden und
    alle Tatsachen- und Vergleichsfelder gleich bleiben. -/
def Benutzung.Verfeinert (b b' : Benutzung) : Prop :=
  b.geschaeftlichInland = b'.geschaeftlichInland ∧
  b.zugestimmt = b'.zugestimmt ∧
  b.zeichen = b'.zeichen ∧
  b.waren = b'.waren ∧
  Grundlagen.Wertung.Wertung.Verfeinert b.verwechslungsgefahr b'.verwechslungsgefahr ∧
  Grundlagen.Wertung.Wertung.Verfeinert b.bekannt b'.bekannt ∧
  Grundlagen.Wertung.Wertung.Verfeinert b.ausnutzungOderBeeintraechtigung b'.ausnutzungOderBeeintraechtigung ∧
  b.imEwrInVerkehrGebracht = b'.imEwrInVerkehrGebracht ∧
  Grundlagen.Wertung.Wertung.Verfeinert b.berechtigteGruende b'.berechtigteGruende

/-- Das Verbotsrecht: der erste erfüllte Tatbestand oder ein Offen-Ausgang, wenn der erste einschlägige
    Tatbestand an einer nicht entschiedenen Wertung hängt. „Kein Verbotsrecht nach diesen Tatbeständen“ ist
    nicht „erlaubt“: andere Rechte (etwa UWG § 9, ältere Rechte) bleiben unberührt. -/
inductive Verbot where
  /-- § 10 Abs 1 Z 1: gleiches Zeichen, gleiche Waren (gilt unter den Voreinstellungen
      `geschaeftlichInland := true`, `zugestimmt := false` und `imEwrInVerkehrGebracht := false`, sofern
      diese nicht abweichend gesetzt sind). -/
  | doppelidentitaet
  /-- § 10 Abs 1 Z 2: gleiches oder ähnliches Zeichen, gleiche oder ähnliche Waren, Verwechslungsgefahr
      (gilt unter den Voreinstellungen `geschaeftlichInland := true`, `zugestimmt := false` und
      `imEwrInVerkehrGebracht := false`, sofern diese nicht abweichend gesetzt sind). -/
  | verwechslungsgefahr
  /-- § 10 Abs 2: bekannte Marke, unabhängig von der Warenähnlichkeit (gilt unter den Voreinstellungen
      `geschaeftlichInland := true`, `zugestimmt := false` und `imEwrInVerkehrGebracht := false`, sofern
      diese nicht abweichend gesetzt sind). -/
  | bekannteMarke
  /-- Kein Verbotsrecht nach § 10 Abs 1 und 2 (oder Zustimmung, kein geschäftlicher Verkehr). -/
  | keinVerbotNachDiesenTatbestaenden
  /-- Erschöpfung nach § 10b Abs 1: die Marke gewährt nicht das Recht zu verbieten. -/
  | erschoepft
  /-- § 10b Abs 2: Waren wurden im EWR in Verkehr gebracht, aber ob berechtigte Gründe gegen den weiteren
      Vertrieb sprechen (`berechtigteGruende`), ist offen (AP 177). Hinweis: In 126 von 243 Kombinationen
      aus `zeichen`, `waren` und den drei Tatbestandswertungen (bei `berechtigteGruende = offen`) steht
      `hatVerbotsrecht = .nein` bereits fest (z. B. verschiedenes Zeichen), dennoch liefert `verbot`
      `erschoepfungOffen`, weil ein festes Etikett (`erschoepft` gegenüber
      `keinVerbotNachDiesenTatbestaenden`) gegen die Verfeinerungs-Monotonie verstieße — offen ist dort nur
      der Konstruktor/das Etikett, nicht die Frage des Verbotsrechts. -/
  | erschoepfungOffen
  /-- § 10 Abs 1 Z 2: `verwechslungsgefahr` ist offen (bei gleichem/ähnlichem Zeichen und gleichen/ähnlichen
      Waren ohne Doppelidentität), während § 10 Abs 2 bereits entschieden ist (AP 177). -/
  | verwechslungsgefahrOffen
  /-- § 10 Abs 2: `bekannt` oder `ausnutzungOderBeeintraechtigung` ist offen, während § 10 Abs 1 Z 1 und Z 2
      nicht greifen (AP 177). Rechtsprechung (Beweisverteilung nicht modelliert): Nach RS0120365 ist bei
      identischer Verwendung des bekannten Kennzeichens die Unlauterkeit „häufig zu vermuten“, bei einem
      ähnlichen Zeichen liege es „nahe, unlautere Motive zu vermuten“; die Rechtswidrigkeit entfalle „nur,
      wenn der Verletzer besondere Umstände geltend macht, die sein Verhalten rechtfertigen“. -/
  | bekannteMarkeOffen
  /-- Sowohl § 10 Abs 1 Z 2 (`verwechslungsgefahr`) als auch § 10 Abs 2 (`bekannt` /
      `ausnutzungOderBeeintraechtigung`) hängen an offenen Wertungen (AP 177). -/
  | tatbestandOffen
  deriving DecidableEq, Repr

/-- Ist das Ergebnis von `verbot` offen (hängt der Ausgang an mindestens einer offenen Wertung)? -/
def Verbot.istOffen : Verbot → Prop
  | .erschoepfungOffen | .verwechslungsgefahrOffen | .bekannteMarkeOffen | .tatbestandOffen => True
  | _ => False

instance (v : Verbot) : Decidable v.istOffen := by
  cases v <;> unfold Verbot.istOffen <;> infer_instance

/-- § 10 Abs 1 Z 2 als `Wertung`: greift nur bei gleichem oder ähnlichem Zeichen und gleichen oder ähnlichen
    Waren. -/
def Benutzung.z2W (b : Benutzung) : Grundlagen.Wertung.Wertung :=
  if b.zeichen != .verschieden && b.waren != .verschieden then b.verwechslungsgefahr else .nein

/-- § 10 Abs 2 als `Wertung`: greift nur bei gleichem oder ähnlichem Zeichen und Kleene-„und“ von `bekannt`
    und `ausnutzungOderBeeintraechtigung`. -/
def Benutzung.abs2W (b : Benutzung) : Grundlagen.Wertung.Wertung :=
  if b.zeichen != .verschieden then
    Grundlagen.Wertung.Wertung.und b.bekannt b.ausnutzungOderBeeintraechtigung
  else .nein

/-- Ist mindestens einer der drei Verletzungstatbestände des § 10 Abs 1 Z 1, Z 2 oder Abs 2 erfüllt? -/
def Benutzung.tatbestandW (b : Benutzung) : Grundlagen.Wertung.Wertung :=
  if b.zeichen == .gleich && b.waren == .gleich then .ja
  else Grundlagen.Wertung.Wertung.oder b.z2W b.abs2W

/-- § 10, § 10b: Das Verbotsrecht des Markeninhabers. Die Erschöpfung (§ 10b Abs 1) geht vor, außer es
    gibt berechtigte Gründe (Abs 2). Die drei `Bool`-Voreinstellungen von `Benutzung`
    (`geschaeftlichInland := true`, `zugestimmt := false`, `imEwrInVerkehrGebracht := false`) wirken streng
    gegen den Dritten. `verbot` liefert erst dann einen Offen-Ausgang, wenn eine offene Wertung auf dem
    Prüfpfad liegt; bei `imEwrInVerkehrGebracht = true` und offenem `berechtigteGruende` folgt
    `erschoepfungOffen` auch in den 126 (von 243) Kombinationen mit `hatVerbotsrecht = .nein`, weil ein
    festes Etikett
    (`erschoepft` oder `keinVerbotNachDiesenTatbestaenden`) gegen die Verfeinerungs-Monotonie verstieße —
    offen ist dort nur der Konstruktor/das Etikett.
    @key 10002180/p10/abs1
    @key 10002180/p10/abs1/satz1
    @key 10002180/p10/abs1/z1
    @key 10002180/p10/abs1/z2
    @key 10002180/p10/abs2/satz1
    @key 10002180/p10b/abs1
    @key 10002180/p10b/abs2 -/
def verbot (b : Benutzung) : Verbot :=
  if !b.geschaeftlichInland || b.zugestimmt then .keinVerbotNachDiesenTatbestaenden
  else if b.imEwrInVerkehrGebracht then
    match b.berechtigteGruende with
    | .nein => .erschoepft
    | .offen => .erschoepfungOffen
    | .ja =>
        if b.zeichen == .gleich && b.waren == .gleich then .doppelidentitaet
        else match b.z2W, b.abs2W with
        | .ja, _ => .verwechslungsgefahr
        | .nein, .ja => .bekannteMarke
        | .nein, .nein => .keinVerbotNachDiesenTatbestaenden
        | .nein, .offen => .bekannteMarkeOffen
        | .offen, .offen => .tatbestandOffen
        | .offen, _ => .verwechslungsgefahrOffen
  else if b.zeichen == .gleich && b.waren == .gleich then .doppelidentitaet
  else match b.z2W, b.abs2W with
  | .ja, _ => .verwechslungsgefahr
  | .nein, .ja => .bekannteMarke
  | .nein, .nein => .keinVerbotNachDiesenTatbestaenden
  | .nein, .offen => .bekannteMarkeOffen
  | .offen, .offen => .tatbestandOffen
  | .offen, _ => .verwechslungsgefahrOffen

/-- Hat der Inhaber ein Verbotsrecht nach §§ 10, 10b MSchG (`Grundlagen.Wertung.Wertung`)?
    Kleene-Verknüpfung: geschäftlich im Inland ohne Zustimmung, keine wirksame Erschöpfung und mindestens ein
    Tatbestand des § 10 erfüllt (`Benutzung.tatbestandW`). Dabei gelten die drei `Bool`-Voreinstellungen
    `geschaeftlichInland := true`, `zugestimmt := false` und `imEwrInVerkehrGebracht := false` (streng
    gegen den Dritten). -/
def hatVerbotsrecht (b : Benutzung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und
    (Grundlagen.Wertung.Wertung.ofBool (b.geschaeftlichInland && !b.zugestimmt))
    (Grundlagen.Wertung.Wertung.und
      (if b.imEwrInVerkehrGebracht then b.berechtigteGruende else .ja)
      b.tatbestandW)

/-- **Satz (Monotonie von `Benutzung.z2W`, AP 177).** -/
theorem z2W_mono {b b' : Benutzung} (h : b.Verfeinert b') :
    Grundlagen.Wertung.Wertung.Verfeinert b.z2W b'.z2W := by
  obtain ⟨_, _, hz, hw, hv, _, _, _, _⟩ := h
  unfold Benutzung.z2W
  rw [hz, hw]
  split
  · exact hv
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _

/-- **Satz (Monotonie von `Benutzung.abs2W`, AP 177).** -/
theorem abs2W_mono {b b' : Benutzung} (h : b.Verfeinert b') :
    Grundlagen.Wertung.Wertung.Verfeinert b.abs2W b'.abs2W := by
  obtain ⟨_, _, hz, _, _, hb, ha, _, _⟩ := h
  unfold Benutzung.abs2W
  rw [hz]
  split
  · exact Grundlagen.Wertung.Wertung.und_mono hb ha
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _

/-- **Satz (Monotonie von `Benutzung.tatbestandW`, AP 177).** -/
theorem tatbestandW_mono {b b' : Benutzung} (h : b.Verfeinert b') :
    Grundlagen.Wertung.Wertung.Verfeinert b.tatbestandW b'.tatbestandW := by
  have hz2 := z2W_mono h
  have ha2 := abs2W_mono h
  obtain ⟨_, _, hz, hw, _, _, _, _, _⟩ := h
  unfold Benutzung.tatbestandW
  rw [hz, hw]
  split
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  · exact Grundlagen.Wertung.Wertung.oder_mono hz2 ha2

/-- **Satz (Monotonie von `hatVerbotsrecht`, AP 177):** Verfeinerung der Wertungen verfeinert das
    Verbotsrecht. -/
theorem hatVerbotsrecht_mono {b b' : Benutzung} (h : b.Verfeinert b') :
    Grundlagen.Wertung.Wertung.Verfeinert (hatVerbotsrecht b) (hatVerbotsrecht b') := by
  have ht := tatbestandW_mono h
  obtain ⟨hg, hzu, _, _, _, _, _, he, hbg⟩ := h
  unfold hatVerbotsrecht
  rw [hg, hzu, he]
  apply Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
  apply Grundlagen.Wertung.Wertung.und_mono _ ht
  split
  · exact hbg
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _

/-- **Satz (bestimmt bleibt bestimmt, `hatVerbotsrecht`, AP 177):** Steht `hatVerbotsrecht b` schon als
    `ja` oder `nein` fest, bleibt es bei jeder Verfeinerung gleich. -/
theorem hatVerbotsrecht_bestimmt_bleibt {b b' : Benutzung} (h : b.Verfeinert b')
    (hb : hatVerbotsrecht b ≠ .offen) : hatVerbotsrecht b' = hatVerbotsrecht b :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (hatVerbotsrecht_mono h) hb).symm

/-- **Satz (bestimmt bleibt bestimmt, `verbot`, AP 177):** Ist das Ergebnis von `verbot` für `b` schon
    bestimmt (kein Offen-Ausgang), so bleibt es bei jeder Verfeinerung `b'` der vier Wertungen gleich. -/
theorem verbot_bestimmt_bleibt {b b' : Benutzung} (h : b.Verfeinert b')
    (hb : ¬ (verbot b).istOffen) : verbot b' = verbot b := by
  have hz2 := z2W_mono h
  have ha2 := abs2W_mono h
  obtain ⟨hg, hzu, hz, hw, _, _, _, he, hbg⟩ := h
  unfold verbot at hb ⊢
  rw [← hg, ← hzu, ← hz, ← hw, ← he]
  by_cases hskip : (!b.geschaeftlichInland || b.zugestimmt) = true
  · simp [hskip]
  · simp only [hskip, Bool.false_eq_true, ↓reduceIte] at hb ⊢
    by_cases hewr : b.imEwrInVerkehrGebracht = true
    · simp only [hewr, ↓reduceIte] at hb ⊢
      cases hbg1 : b.berechtigteGruende <;> simp only [hbg1, Verbot.istOffen] at hb ⊢
      · have hbg2 : b'.berechtigteGruende = .ja :=
          (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hbg (by simp [hbg1])).symm.trans hbg1
        rw [hbg2]
        by_cases hdopp : (b.zeichen == .gleich && b.waren == .gleich) = true
        · simp [hdopp]
        · simp only [hdopp, Bool.false_eq_true, ↓reduceIte] at hb ⊢
          cases h1 : b.z2W <;> cases h3 : b.abs2W <;> simp only [h1, h3] at hb ⊢
          · have h2 : b'.z2W = .ja :=
              (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hz2 (by simp [h1])).symm.trans h1
            simp [h2]
          · have h2 : b'.z2W = .ja :=
              (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hz2 (by simp [h1])).symm.trans h1
            simp [h2]
          · have h2 : b'.z2W = .ja :=
              (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hz2 (by simp [h1])).symm.trans h1
            simp [h2]
          · have h2 : b'.z2W = .nein :=
              (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hz2 (by simp [h1])).symm.trans h1
            have h4 : b'.abs2W = .ja :=
              (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt ha2 (by simp [h3])).symm.trans h3
            simp [h2, h4]
          · have h2 : b'.z2W = .nein :=
              (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hz2 (by simp [h1])).symm.trans h1
            have h4 : b'.abs2W = .nein :=
              (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt ha2 (by simp [h3])).symm.trans h3
            simp [h2, h4]
          · exact absurd trivial hb
          · exact absurd trivial hb
          · exact absurd trivial hb
          · exact absurd trivial hb
      · have hbg2 : b'.berechtigteGruende = .nein :=
          (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hbg (by simp [hbg1])).symm.trans hbg1
        simp [hbg2]
      · exact absurd trivial hb
    · simp only [hewr, Bool.false_eq_true, ↓reduceIte] at hb ⊢
      by_cases hdopp : (b.zeichen == .gleich && b.waren == .gleich) = true
      · simp [hdopp]
      · simp only [hdopp, Bool.false_eq_true, ↓reduceIte] at hb ⊢
        cases h1 : b.z2W <;> cases h3 : b.abs2W <;> simp only [h1, h3, Verbot.istOffen] at hb ⊢
        · have h2 : b'.z2W = .ja :=
            (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hz2 (by simp [h1])).symm.trans h1
          simp [h2]
        · have h2 : b'.z2W = .ja :=
            (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hz2 (by simp [h1])).symm.trans h1
          simp [h2]
        · have h2 : b'.z2W = .ja :=
            (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hz2 (by simp [h1])).symm.trans h1
          simp [h2]
        · have h2 : b'.z2W = .nein :=
            (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hz2 (by simp [h1])).symm.trans h1
          have h4 : b'.abs2W = .ja :=
            (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt ha2 (by simp [h3])).symm.trans h3
          simp [h2, h4]
        · have h2 : b'.z2W = .nein :=
            (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hz2 (by simp [h1])).symm.trans h1
          have h4 : b'.abs2W = .nein :=
            (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt ha2 (by simp [h3])).symm.trans h3
          simp [h2, h4]
        · exact absurd trivial hb
        · exact absurd trivial hb
        · exact absurd trivial hb
        · exact absurd trivial hb

/-- **Satz (offene berechtigte Gründe ergeben nie `erschoepft` oder ein Verbotsrecht, AP 177):** Wurden
    Waren im EWR in Verkehr gebracht (geschäftlich im Inland, ohne Zustimmung) und ist `berechtigteGruende`
    offen, liefert `verbot` zwingend `erschoepfungOffen`. -/
theorem verbot_erschoepfung_offen (b : Benutzung) (hg : b.geschaeftlichInland = true)
    (hz : b.zugestimmt = false) (he : b.imEwrInVerkehrGebracht = true)
    (hb : b.berechtigteGruende = .offen) : verbot b = .erschoepfungOffen := by
  simp [verbot, hg, hz, he, hb]

/-- Befund: Doppelidentität verbietet auch ohne Verwechslungsgefahr (§ 10 Abs 1 Z 1) und auch bei offener
    Verwechslungsgefahr, unter den Voreinstellungen `geschaeftlichInland := true`, `zugestimmt := false` und
    `imEwrInVerkehrGebracht := false`. -/
theorem doppelidentitaet_ohne_verwechslung :
    verbot { zeichen := .gleich, waren := .gleich } = .doppelidentitaet ∧
    verbot { zeichen := .gleich, waren := .gleich, verwechslungsgefahr := .nein }
      = .doppelidentitaet := by
  decide

/-- Befund: Die bekannte Marke schützt auch gegen die Benutzung für unähnliche Waren (§ 10 Abs 2);
    ohne Bekanntheit oder ohne Ausnutzen oder Beeinträchtigen gibt es dort kein Verbot. -/
theorem bekannte_marke_auch_bei_unaehnlichen_waren :
    verbot { zeichen := .aehnlich, waren := .verschieden, bekannt := .ja,
             ausnutzungOderBeeintraechtigung := .ja } = .bekannteMarke ∧
    verbot { zeichen := .aehnlich, waren := .verschieden, bekannt := .nein,
             ausnutzungOderBeeintraechtigung := .ja } = .keinVerbotNachDiesenTatbestaenden ∧
    verbot { zeichen := .aehnlich, waren := .verschieden, bekannt := .ja,
             ausnutzungOderBeeintraechtigung := .nein } = .keinVerbotNachDiesenTatbestaenden := by
  decide

/-- Befund: Erschöpfung geht vor (§ 10b Abs 1): Wurden die Waren im EWR in Verkehr gebracht
    (`imEwrInVerkehrGebracht = true`, geschäftlich im Inland, ohne Zustimmung) und hat der Inhaber keine
    berechtigten Gründe nach Abs 2 (`berechtigteGruende = nein`), besteht kein Verbotsrecht
    (`hatVerbotsrecht b = .nein`). -/
theorem erschoepfung_geht_vor (b : Benutzung) (hg : b.geschaeftlichInland = true)
    (hz : b.zugestimmt = false) (he : b.imEwrInVerkehrGebracht = true)
    (hb : b.berechtigteGruende = .nein) : hatVerbotsrecht b = .nein := by
  simp [hatVerbotsrecht, hg, hz, he, hb, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]

/-- Beispiele (Nicht-Leerheit): jeder entschiedene und jeder offene Ausgang des Verbotsrechts sowie
    Erschöpfung mit, ohne und bei offenen berechtigten Gründen. Angenommen: jeweils ausdrücklich gesetzte
    Wertungen; eine offene Wertung, auf die es ankommt, führt nicht zu `keinVerbotNachDiesenTatbestaenden`
    oder `erschoepft`. -/
theorem verbot_ausgaenge :
    verbot { zeichen := .gleich, waren := .gleich } = .doppelidentitaet ∧
    verbot { zeichen := .aehnlich, waren := .aehnlich, verwechslungsgefahr := .ja }
      = .verwechslungsgefahr ∧
    verbot { zeichen := .aehnlich, waren := .verschieden, bekannt := .ja,
             ausnutzungOderBeeintraechtigung := .ja } = .bekannteMarke ∧
    verbot { zeichen := .aehnlich, waren := .aehnlich, verwechslungsgefahr := .nein,
             bekannt := .nein } = .keinVerbotNachDiesenTatbestaenden ∧
    verbot { zeichen := .gleich, waren := .gleich, zugestimmt := true }
      = .keinVerbotNachDiesenTatbestaenden ∧
    verbot { zeichen := .gleich, waren := .gleich, imEwrInVerkehrGebracht := true,
             berechtigteGruende := .nein } = .erschoepft ∧
    verbot { zeichen := .gleich, waren := .gleich, imEwrInVerkehrGebracht := true }
      = .erschoepfungOffen ∧
    verbot { zeichen := .gleich, waren := .gleich, imEwrInVerkehrGebracht := true,
             berechtigteGruende := .ja } = .doppelidentitaet ∧
    verbot { zeichen := .gleich, waren := .gleich, geschaeftlichInland := false }
      = .keinVerbotNachDiesenTatbestaenden ∧
    verbot { zeichen := .aehnlich, waren := .aehnlich } = .tatbestandOffen ∧
    verbot { zeichen := .aehnlich, waren := .aehnlich, bekannt := .nein }
      = .verwechslungsgefahrOffen ∧
    verbot { zeichen := .aehnlich, waren := .aehnlich, verwechslungsgefahr := .nein }
      = .bekannteMarkeOffen ∧
    hatVerbotsrecht { zeichen := .aehnlich, waren := .aehnlich, bekannt := .ja,
                      ausnutzungOderBeeintraechtigung := .ja } = .ja ∧
    hatVerbotsrecht { zeichen := .verschieden, waren := .gleich, imEwrInVerkehrGebracht := true }
      = .nein ∧
    hatVerbotsrecht { zeichen := .aehnlich, waren := .aehnlich } = .offen := by
  decide

/-- `verbot_bestimmt_bleibt` angewendet — Zweig `doppelidentitaet` (Nicht-Leerheit: offene Wertungen
    ändern nichts). -/
example : verbot { zeichen := .gleich, waren := .gleich, verwechslungsgefahr := .nein } =
    verbot { zeichen := .gleich, waren := .gleich } :=
  verbot_bestimmt_bleibt
    ⟨rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ (by decide)

/-- `verbot_bestimmt_bleibt` angewendet — Zweig `verwechslungsgefahr` (Nicht-Leerheit: `bekannt` offen). -/
example : verbot { zeichen := .aehnlich, waren := .aehnlich, verwechslungsgefahr := .ja, bekannt := .ja } =
    verbot { zeichen := .aehnlich, waren := .aehnlich, verwechslungsgefahr := .ja } :=
  verbot_bestimmt_bleibt
    ⟨rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.offen_verfeinert _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ (by decide)

/-- `verbot_bestimmt_bleibt` angewendet — Zweig `bekannteMarke` (Nicht-Leerheit: `verwechslungsgefahr`
    offen bei unähnlichen Waren). -/
example :
    let b : Benutzung :=
      { zeichen := .aehnlich, waren := .verschieden, bekannt := .ja,
        ausnutzungOderBeeintraechtigung := .ja }
    verbot { b with verwechslungsgefahr := .ja } = verbot b :=
  verbot_bestimmt_bleibt
    ⟨rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ (by decide)

/-- `verbot_bestimmt_bleibt` angewendet — Zweig `erschoepft` (Nicht-Leerheit: `verwechslungsgefahr` offen). -/
example :
    let b : Benutzung :=
      { zeichen := .aehnlich, waren := .aehnlich, imEwrInVerkehrGebracht := true,
        berechtigteGruende := .nein }
    verbot { b with verwechslungsgefahr := .ja } = verbot b :=
  verbot_bestimmt_bleibt
    ⟨rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ (by decide)

/-- `verbot_bestimmt_bleibt` angewendet — Zweig `keinVerbotNachDiesenTatbestaenden` (Nicht-Leerheit:
    verschiedenes Zeichen bei offenen Wertungen). -/
example : verbot { zeichen := .verschieden, waren := .gleich, bekannt := .ja } =
    verbot { zeichen := .verschieden, waren := .gleich } :=
  verbot_bestimmt_bleibt
    ⟨rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.offen_verfeinert _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ (by decide)

/-- `hatVerbotsrecht_bestimmt_bleibt` angewendet — Zweige `ja` (bekannte Marke bei offener
    Verwechslungsgefahr) und `nein` (verschiedenes Zeichen bei offenen berechtigten Gründen). -/
example :
    let b1 : Benutzung :=
      { zeichen := .aehnlich, waren := .aehnlich, bekannt := .ja,
        ausnutzungOderBeeintraechtigung := .ja }
    let b2 : Benutzung :=
      { zeichen := .verschieden, waren := .gleich, imEwrInVerkehrGebracht := true }
    hatVerbotsrecht { b1 with verwechslungsgefahr := .nein } = hatVerbotsrecht b1 ∧
    hatVerbotsrecht { b2 with berechtigteGruende := .ja } = hatVerbotsrecht b2 :=
  ⟨hatVerbotsrecht_bestimmt_bleibt
    ⟨rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ (by decide),
   hatVerbotsrecht_bestimmt_bleibt
    ⟨rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _⟩ (by decide)⟩

/-- Die Arten der Benutzung nach § 10a Z 1 bis 6. -/
inductive Benutzungsart where
  /-- Z 1: Zeichen auf Waren, Verpackung oder Gegenständen anbringen. -/
  | anbringen
  /-- Z 2: unter dem Zeichen Waren oder Dienstleistungen anbieten, in Verkehr bringen, besitzen. -/
  | anbieten
  /-- Z 3: Waren unter dem Zeichen einführen oder ausführen. -/
  | einAusfuhr
  /-- Z 4: als Handelsname oder Unternehmensbezeichnung (oder Teil davon). -/
  | handelsname
  /-- Z 5: in Geschäftspapieren, Ankündigungen oder Werbung. -/
  | werbung
  /-- Z 6: in vergleichender Werbung, die den Bestimmungen des UWG zuwiderläuft. -/
  | vergleichendeWerbung
  deriving DecidableEq, Repr

/-- § 10a: Gilt diese Handlung als Benutzung zur Kennzeichnung? Z 6 nur, wenn die vergleichende Werbung
    dem UWG zuwiderläuft (Parameter). Die Aufzählung ist nicht abschließend („insbesondere“).
    @key 10002180/p10a/t1
    @key 10002180/p10a/z1
    @key 10002180/p10a/z2
    @key 10002180/p10a/z3
    @key 10002180/p10a/z4
    @key 10002180/p10a/z5
    @key 10002180/p10a/z6 -/
def istBenutzung (a : Benutzungsart) (uwgWidrig : Bool) : Bool :=
  match a with
  | .vergleichendeWerbung => uwgWidrig
  | _ => true

example : istBenutzung .handelsname false = true ∧ istBenutzung .vergleichendeWerbung true = true ∧
    istBenutzung .vergleichendeWerbung false = false := by decide

/-- § 51 Abs 1: Unterlassungsklage, wer verletzt wird oder eine Verletzung zu besorgen hat.
    @key 10002180/p51/abs1 -/
def unterlassungsklage (verletzt verletzungZuBesorgen : Bool) : Bool := verletzt || verletzungZuBesorgen

/-- Grad des Verschuldens des Verletzers. -/
inductive Verschulden where
  /-- Kein Verschulden. -/
  | keines
  /-- Leichte Fahrlässigkeit. -/
  | leicht
  /-- Grobe Fahrlässigkeit. -/
  | grob
  /-- Vorsatz. -/
  | vorsatz
  deriving DecidableEq, Repr

/-- § 53 Abs 2: Schuldhaft, also mindestens leichte Fahrlässigkeit. -/
def schuldhaft : Verschulden → Bool
  | .keines => false
  | _ => true

/-- § 53 Abs 3: grobe Fahrlässigkeit oder Vorsatz. -/
def grobOderVorsatz : Verschulden → Bool
  | .grob | .vorsatz => true
  | _ => false

/-- § 53: Wählbare Ansprüche. -/
structure Entgeltansprueche where
  /-- Angemessenes Entgelt (Abs 1), bei unbefugter Benutzung, auch ohne Verschulden. -/
  angemessenesEntgelt : Bool
  /-- Schadenersatz oder Gewinnherausgabe statt des Entgelts (Abs 2), nur bei Verschulden. -/
  schadenersatzOderGewinn : Bool
  /-- Das Doppelte des Entgelts ohne Schadensnachweis (Abs 3), nur bei grober Fahrlässigkeit oder
      Vorsatz. -/
  doppeltesEntgelt : Bool
  deriving DecidableEq, Repr

/-- § 53 Abs 1 bis 3. `unbefugt`: unbefugte Benutzung der Marke (Verbotsrecht, keine Zustimmung).
    @key 10002180/p53/abs1
    @key 10002180/p53/abs2/satz1
    @key 10002180/p53/abs2/z1
    @key 10002180/p53/abs2/z2
    @key 10002180/p53/abs2/s1 -/
def ansprueche (unbefugt : Bool) (v : Verschulden) : Entgeltansprueche :=
  ⟨unbefugt, unbefugt && schuldhaft v, unbefugt && grobOderVorsatz v⟩

/-- Das höchste Entgelt ohne Schadensnachweis in Cent (Abs 1 oder, bei grober Fahrlässigkeit oder
    Vorsatz, Abs 3: das Doppelte) bei unbefugter Benutzung; `entgelt` ist das angemessene Entgelt.
    @key 10002180/p53/abs3 -/
def hoechstesEntgelt (entgelt : Nat) (v : Verschulden) : Nat :=
  if grobOderVorsatz v then 2 * entgelt else entgelt

/-- Befund: Mit schwererem Verschulden **sinkt** das Entgelt ohne Schadensnachweis nie (es steigt von
    leichter zu grober Fahrlässigkeit auf das Doppelte, § 53 Abs 3; Gegenbeispiel zur umgekehrten
    Richtung: `hoechstesEntgelt 1000 .leicht = 1000 < 2000 = hoechstesEntgelt 1000 .grob`). -/
theorem entgelt_monoton_im_verschulden (e : Nat) :
    hoechstesEntgelt e .keines ≤ hoechstesEntgelt e .leicht ∧
    hoechstesEntgelt e .leicht ≤ hoechstesEntgelt e .grob ∧
    hoechstesEntgelt e .grob ≤ hoechstesEntgelt e .vorsatz := by
  simp [hoechstesEntgelt, grobOderVorsatz]
  omega

/-- Befund: Das Doppelte des Entgelts gibt es nur zusammen mit dem Anspruch auf Schadenersatz oder
    Gewinnherausgabe: jedes Verschulden, das Abs 3 trägt, trägt auch Abs 2. -/
theorem doppeltes_entgelt_setzt_verschulden_voraus (u : Bool) (v : Verschulden)
    (h : (ansprueche u v).doppeltesEntgelt = true) :
    (ansprueche u v).schadenersatzOderGewinn = true := by
  cases u <;> cases v <;> simp_all [ansprueche, schuldhaft, grobOderVorsatz]

/-- Beispiele (Nicht-Leerheit): Entgelt ohne Verschulden, mit leichtem Verschulden, mit Vorsatz. -/
example :
    ansprueche true .keines = ⟨true, false, false⟩ ∧
    ansprueche true .leicht = ⟨true, true, false⟩ ∧
    ansprueche true .vorsatz = ⟨true, true, true⟩ ∧
    ansprueche false .vorsatz = ⟨false, false, false⟩ ∧
    hoechstesEntgelt 1000 .vorsatz = 2000 ∧ hoechstesEntgelt 1000 .leicht = 1000 ∧
    hoechstesEntgelt 1000 .grob = 2000 ∧
    unterlassungsklage false true = true ∧ unterlassungsklage false false = false := by
  decide

end AustrianLawLean.MarkSchG.Verletzung
