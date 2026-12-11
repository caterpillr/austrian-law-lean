import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Verbandsverantwortlichkeit: Verband, Entscheidungsträger, Mitarbeiter (§§ 1 bis 3 VbVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. Verbandsverantwortlichkeitsgesetz
(Gesetzesnummer 20004425): § 1 (`NOR40095468`), § 2 (`NOR40071333`), § 3 (`NOR40071334`).

Zitate:
* **§ 1 Abs 1 Satz 2 VbVG:** „Straftat im Sinne dieses Gesetzes ist eine nach einem Bundes- oder
  Landesgesetz mit gerichtlicher Strafe bedrohte Handlung; auf Finanzvergehen ist dieses Bundesgesetz
  jedoch nur insoweit anzuwenden, als dies im Finanzstrafgesetz, BGBl. Nr. 129/1958, vorgesehen ist.“
* **§ 1 Abs 2 VbVG:** „Verbände im Sinne dieses Gesetzes sind juristische Personen sowie eingetragene
  Personengesellschaften und Europäische wirtschaftliche Interessenvereinigungen.“
* **§ 1 Abs 3 VbVG:** „Keine Verbände im Sinne dieses Gesetzes sind 1. die Verlassenschaft; 2. Bund,
  Länder, Gemeinden und andere juristische Personen, soweit sie in Vollziehung der Gesetze handeln;
  3. anerkannte Kirchen, Religionsgesellschaften und religiöse Bekenntnisgemeinschaften, soweit sie
  seelsorgerisch tätig sind.“
* **§ 2 Abs 1 VbVG:** „Entscheidungsträger im Sinne dieses Gesetzes ist, wer 1. Geschäftsführer,
  Vorstandsmitglied oder Prokurist ist oder aufgrund organschaftlicher oder rechtsgeschäftlicher
  Vertretungsmacht in vergleichbarer Weise dazu befugt ist, den Verband nach außen zu vertreten, 2.
  Mitglied des Aufsichtsrates oder des Verwaltungsrates ist oder sonst Kontrollbefugnisse in leitender
  Stellung ausübt, oder 3. sonst maßgeblichen Einfluss auf die Geschäftsführung des Verbandes
  ausübt.“
* **§ 2 Abs 2 VbVG:** „Mitarbeiter im Sinne dieses Gesetzes ist, wer 1. auf Grund eines Arbeits-,
  Lehr- oder anderen Ausbildungsverhältnisses, 2. auf Grund eines dem Heimarbeitsgesetz 1960, BGBl.
  Nr. 105/1961, unterliegenden oder eines arbeitnehmerähnlichen Verhältnisses, 3. als überlassene
  Arbeitskraft (§ 3 Abs. 4 des Arbeitskräfteüberlassungsgesetzes – AÜG, BGBl. Nr. 196/1988) oder 4.
  auf Grund eines Dienst- oder sonst eines besonderen öffentlichrechtlichen Rechtsverhältnisses
  Arbeitsleistungen für den Verband erbringt.“
* **§ 3 Abs 1 VbVG:** „Ein Verband ist unter den weiteren Voraussetzungen des Abs. 2 oder des Abs. 3
  für eine Straftat verantwortlich, wenn 1. die Tat zu seinen Gunsten begangen worden ist oder 2.
  durch die Tat Pflichten verletzt worden sind, die den Verband treffen.“
* **§ 3 Abs 2 VbVG:** „Für Straftaten eines Entscheidungsträgers ist der Verband verantwortlich, wenn
  der Entscheidungsträger als solcher die Tat rechtswidrig und schuldhaft begangen hat.“
* **§ 3 Abs 3 VbVG:** „Für Straftaten von Mitarbeitern ist der Verband verantwortlich, wenn 1.
  Mitarbeiter den Sachverhalt, der dem gesetzlichen Tatbild entspricht, rechtswidrig verwirklicht
  haben; der Verband ist für eine Straftat, die vorsätzliches Handeln voraussetzt, nur verantwortlich,
  wenn ein Mitarbeiter vorsätzlich gehandelt hat; für eine Straftat, die fahrlässiges Handeln
  voraussetzt, nur, wenn Mitarbeiter die nach den Umständen gebotene Sorgfalt außer acht gelassen
  haben; und 2. die Begehung der Tat dadurch ermöglicht oder wesentlich erleichtert wurde, dass
  Entscheidungsträger die nach den Umständen gebotene und zumutbare Sorgfalt außer acht gelassen
  haben, insbesondere indem sie wesentliche technische, organisatorische oder personelle Maßnahmen
  zur Verhinderung solcher Taten unterlassen haben.“
* **§ 3 Abs 4 VbVG:** „Die Verantwortlichkeit eines Verbandes für eine Tat und die Strafbarkeit von
  Entscheidungsträgern oder Mitarbeitern wegen derselben Tat schließen einander nicht aus.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "VbVG §3" --gericht Justiz` (RIS, 4. Dezember 2026), ebenso zu §§ 2, 4,
6, 19 (zu §§ 2 und 19 keine Rechtssätze).
* **OGH RS0132041** (`ECLI:AT:OGH0002:2018:RS0132041`): „§ 3 Abs 1 VbVG normiert einen alternativen
  Mischtatbestand, womit es unter dem Aspekt rechtsrichtiger Subsumtion insoweit gleichgültig ist,
  welche der Tatbestandsvarianten des § 3 Abs 1 VbVG verwirklicht worden ist, das heißt, ob die Tat
  zugunsten des belangten Verbandes begangen worden ist (§ 3 Abs 1 Z 1 VbVG) oder durch sie Pflichten
  verletzt worden sind, die den Verband treffen (§ 3 Abs 1 Z 2 VbVG).“ Umgesetzt in
  `abs1_alternativ`.
* **OGH RS0131245** (`ECLI:AT:OGH0002:2017:RS0131245`): „Eine Straftat wird jedenfalls dann zu Gunsten
  des Verbands begangen (§ 3 Abs 1 Z 1 VbVG), wenn dieser durch die Tat bereichert wurde, sich einen
  Aufwand erspart hat, sonst einen (selbst bloß mittelbaren) wirtschaftlichen Vorteil erlangt hat oder
  einer dieser Erfolge hätte eintreten sollen.“ Das Modell fasst dies im Parameter `zuGunsten` zusammen
  (die Wertung bleibt beim Aufrufer).

## Befunde

* **Mitarbeiter müssen nicht schuldhaft handeln (`mitarbeiter_schuld_unerheblich`):** Bei der
  Mitarbeitertat kommt es nach § 3 Abs 3 Z 1 nur auf Rechtswidrigkeit an, bei der
  Entscheidungsträgertat nach Abs 2 zusätzlich auf Schuld (`entscheidungstraeger_braucht_schuld`).
* **Organisationsmangel ist Voraussetzung nur bei Mitarbeitern (`organisationsmangel_nur_bei_mitarbeitern`):**
  Für die Tat eines Entscheidungsträgers verlangt Abs 2 keinen Sorgfaltsverstoß anderer
  Entscheidungsträger; für die Tat eines Mitarbeiters ist er unverzichtbar (Abs 3 Z 2).
* **Vorsatz des Mitarbeiters bei Vorsatzdelikten (`vorsatzdelikt_braucht_vorsatz_des_mitarbeiters`):**
  Handelt der Mitarbeiter bloß fahrlässig, gibt es für ein Vorsatzdelikt keine Verantwortlichkeit.
* **Entscheidungsträger und Mitarbeiter schließen einander aus (`nie_beides`):** Das Modell ordnet
  jede Stellung genau einer Gruppe oder keiner zu. Wer beides sein könnte (etwa ein Geschäftsführer
  mit Dienstvertrag), ist als Entscheidungsträger zu führen (Annahme des Modells).

**Wertung Schuld (AP 177):** Ob der Täter „schuldhaft“ gehandelt hat (§ 3 Abs 2), ist eine `Grundlagen.Wertung.Wertung` (`ja`,
`nein`, `offen`), früher `Bool := true`; die Voreinstellung ist `offen`. Sie zählt nur bei der Tat eines Entscheidungsträgers (bei
Mitarbeitern ist die Schuld unerheblich, `mitarbeiter_schuld_unerheblich`). Bei `offen` und sonst erfüllten Voraussetzungen liefert
`ergebnis` den Ausgang `anknuepfungstatOffen` (früher `schuldOffen`; weder verantwortlich noch nicht verantwortlich), `verantwortlichFestgestellt` ist dann `false` im Sinn
von „nicht festgestellt“ (nicht „nicht verantwortlich“). Steht schon ohne die Schuld fest, dass der Verband nicht verantwortlich ist (kein Verband, kein Bezug, keine
Rechtswidrigkeit …), bleibt es bei jeder Entscheidung dabei (`ergebnis_schuld_offen_bleibt`).

**Wertungen Rechtswidrigkeit und Sorgfaltswidrigkeit (AP 209c):** Auch ob der Täter den Tatbestand „rechtswidrig“ verwirklicht hat
(§ 3 Abs 2 und Abs 3 Z 1: Subsumtion, Rechtfertigungsgründe) und ob Mitarbeiter „die gebotene Sorgfalt außer acht gelassen“ haben
(§ 3 Abs 3 Z 1), sind `Grundlagen.Wertung.Wertung`en mit der Voreinstellung `offen`. Früher stand `rechtswidrig` auf `Bool := true`
(stillschweigend „rechtswidrig“, damit der erste Prüfschritt für jeden Täter bestanden) und `mitarbeiterSorgfaltswidrig` auf
`Bool := false`. Die Rechtsaussage „rechtswidrig“ trägt jetzt der Aufrufer ausdrücklich. `ergebnis` kennt den Ausgang
`anknuepfungstatOffen` (früher `schuldOffen`, jetzt auch für die offene Rechtswidrigkeit und Sorgfaltswidrigkeit): weder verantwortlich
noch nicht verantwortlich. Feststehendes schlägt Offenes: Ist die Rechtswidrigkeit verneint, fehlt die Anknüpfungstat, auch wenn Schuld
oder Sorgfaltswidrigkeit offen sind (`ergebnis_feststehend_schlaegt_offen`); steht aus den Tatsachen schon fest, dass der Verband nicht
verantwortlich ist (kein Verband, kein Bezug, …), bleibt es dabei. Gröber als die Frage „verantwortlich ja oder nein“: Fehlt bei der Tat
eines Mitarbeiters der Organisationsmangel, ist der Verband in jeder Verfeinerung nicht verantwortlich; der Ausgang bleibt trotzdem
`anknuepfungstatOffen`, weil sich der Grund unterscheidet (`ergebnis_offen_beispiele`, Zeile mit Mitarbeiter und ohne Organisationsmangel).

**Annahmen:** (1) `zuGunsten` und `pflichtverletzung` sind Wertungen; es genügt eine (RS0132041).
(2) Für Verbände, die Kapitalgesellschaften sind, gilt § 1 Abs 2 (juristische Person); für Vereine und
Stiftungen ebenso. (3) Das Modell kennt je Tat nur eine Anknüpfungsperson.

## Nicht modelliert

* Die Zurechnung von Taten mehrerer Personen zusammen, die einzeln nicht alle Voraussetzungen erfüllen
  (Abs 2 und 3 nebeneinander); Rechtsnachfolge und Umgründung (§ 10 VbVG).
* Welche Straftat im Einzelnen vorliegt (siehe `StGB/`); Finanzvergehen nach dem FinStrG: das Modell
  stellt nur fest, dass dort das FinStrG maßgeblich ist (`Ergebnis.finanzvergehenNachFinStrG`).
* Abs 4 (Nebeneinander von Verbands- und Individualstrafbarkeit) ist eine Aussage über Verfahren
  gegen Personen; im Modell steht der Verband allein.
* Verfahren (§§ 12 ff VbVG), Verjährung (§ 11 VbVG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VbVG.Verantwortlichkeit

/-! ## Verband (§ 1) -/

/-- Rechtsgebilde, wie sie im Alltag begegnen, zur Prüfung nach § 1 Abs 2 und 3 VbVG. -/
inductive Gebilde where
  /-- § 1 Abs 2: juristische Person (GmbH, AG, Verein, Stiftung, Genossenschaft, FlexCo u. a.). -/
  | juristischePerson
  /-- § 1 Abs 2: eingetragene Personengesellschaft (OG, KG im Firmenbuch). -/
  | eingetragenePersonengesellschaft
  /-- § 1 Abs 2: Europäische wirtschaftliche Interessenvereinigung. -/
  | eewiv
  /-- Einzelunternehmer: natürliche Person, kein Verband. -/
  | einzelunternehmer
  /-- Nicht eingetragene Personengesellschaft (etwa Gesellschaft bürgerlichen Rechts): in § 1 Abs 2
      nicht genannt, daher kein Verband. -/
  | nichtEingetragenePersonengesellschaft
  /-- § 1 Abs 3 Z 1: Verlassenschaft. -/
  | verlassenschaft
  /-- § 1 Abs 3 Z 2: Bund, Land, Gemeinde oder andere öffentlich-rechtliche juristische Person;
      `inVollziehung`: sie handelt in Vollziehung der Gesetze. -/
  | oeffentlichRechtlich (inVollziehung : Bool)
  /-- § 1 Abs 3 Z 3: anerkannte Kirche, Religionsgesellschaft oder Bekenntnisgemeinschaft;
      `seelsorgerisch`: sie ist seelsorgerisch tätig. -/
  | kirche (seelsorgerisch : Bool)
  deriving DecidableEq, Repr

/-- § 1 Abs 2 und 3 VbVG: Ist das Gebilde ein Verband im Sinne des Gesetzes? -/
def istVerband : Gebilde → Bool
  | .juristischePerson => true
  | .eingetragenePersonengesellschaft => true
  | .eewiv => true
  | .einzelunternehmer => false
  | .nichtEingetragenePersonengesellschaft => false
  | .verlassenschaft => false
  | .oeffentlichRechtlich inVollziehung => !inVollziehung
  | .kirche seelsorgerisch => !seelsorgerisch

/-! ## Entscheidungsträger und Mitarbeiter (§ 2) -/

/-- Stellung einer Person im oder zum Verband (§ 2 VbVG); jede Person hat im Modell genau eine. -/
inductive Stellung where
  /-- § 2 Abs 1 Z 1: Geschäftsführer, Vorstandsmitglied, Prokurist oder sonst Vertretungsbefugter. -/
  | vertretungsbefugt
  /-- § 2 Abs 1 Z 2: Aufsichtsrat, Verwaltungsrat oder Kontrollbefugnis in leitender Stellung. -/
  | kontrolle
  /-- § 2 Abs 1 Z 3: sonst maßgeblicher Einfluss auf die Geschäftsführung. -/
  | massgeblicherEinfluss
  /-- § 2 Abs 2 Z 1: Arbeits-, Lehr- oder anderes Ausbildungsverhältnis. -/
  | arbeitsverhaeltnis
  /-- § 2 Abs 2 Z 2: Heimarbeit oder arbeitnehmerähnliches Verhältnis. -/
  | heimarbeitOderArbeitnehmerAehnlich
  /-- § 2 Abs 2 Z 3: überlassene Arbeitskraft (§ 3 Abs 4 AÜG). -/
  | ueberlassen
  /-- § 2 Abs 2 Z 4: Dienst- oder besonderes öffentlich-rechtliches Rechtsverhältnis. -/
  | oeffentlichRechtlichesDienstverhaeltnis
  /-- Keine dieser Stellungen (etwa ein selbständiger Werkunternehmer oder Kunde). -/
  | dritter
  deriving DecidableEq, Repr

/-- § 2 Abs 1 VbVG: Entscheidungsträger. -/
def istEntscheidungstraeger : Stellung → Bool
  | .vertretungsbefugt => true
  | .kontrolle => true
  | .massgeblicherEinfluss => true
  | _ => false

/-- § 2 Abs 2 VbVG: Mitarbeiter. -/
def istMitarbeiter : Stellung → Bool
  | .arbeitsverhaeltnis => true
  | .heimarbeitOderArbeitnehmerAehnlich => true
  | .ueberlassen => true
  | .oeffentlichRechtlichesDienstverhaeltnis => true
  | _ => false

/-- Befund: Im Modell ist niemand zugleich Entscheidungsträger und Mitarbeiter. -/
theorem nie_beides (s : Stellung) : ¬ (istEntscheidungstraeger s = true ∧ istMitarbeiter s = true) := by
  cases s <;> simp [istEntscheidungstraeger, istMitarbeiter]

/-! ## Verantwortlichkeit (§ 3) -/

/-- Die Anknüpfungstat und ihr Umfeld, wie § 3 VbVG sie abfragt. -/
structure Tat where
  /-- § 1 Abs 2 und 3: Was für ein Gebilde ist der Belangte? -/
  gebilde : Gebilde := .juristischePerson
  /-- § 1 Abs 1 Satz 2: Die Tat ist ein Finanzvergehen. -/
  finanzvergehen : Bool := false
  /-- Stellung des Täters (§ 2). -/
  taeter : Stellung
  /-- § 3 Abs 1 Z 1: Die Tat wurde zu Gunsten des Verbandes begangen (Wertung, RS0131245). -/
  zuGunsten : Bool := false
  /-- § 3 Abs 1 Z 2: Durch die Tat wurden Pflichten verletzt, die den Verband treffen. -/
  pflichtverletzung : Bool := false
  /-- § 3 Abs 2 und Abs 3 Z 1: Der Täter hat den Tatbestand rechtswidrig verwirklicht (Wertung: Subsumtion und Rechtfertigungsgründe,
      kein Faktum; seit AP 209c `Wertung`, Voreinstellung `offen`, früher `Bool := true`). -/
  rechtswidrig : Grundlagen.Wertung.Wertung := .offen
  /-- § 3 Abs 2: Der Täter hat schuldhaft gehandelt (Wertung; seit AP 177 `Wertung`, Voreinstellung `offen`, früher `Bool := true`;
      zählt nur bei Entscheidungsträgern). -/
  schuldhaft : Grundlagen.Wertung.Wertung := .offen
  /-- § 3 Abs 3 Z 1: Die Straftat setzt vorsätzliches Handeln voraus (sonst: Fahrlässigkeitsdelikt). -/
  vorsatzdelikt : Bool := false
  /-- § 3 Abs 3 Z 1: Der Mitarbeiter hat vorsätzlich gehandelt. -/
  mitarbeiterVorsatz : Bool := false
  /-- § 3 Abs 3 Z 1: Mitarbeiter haben die gebotene Sorgfalt außer acht gelassen (Wertung des Sorgfaltsmaßstabs, kein Faktum; seit
      AP 209c `Wertung`, Voreinstellung `offen`, früher `Bool := false`; zählt nur bei Mitarbeitern und Fahrlässigkeitsdelikten). -/
  mitarbeiterSorgfaltswidrig : Grundlagen.Wertung.Wertung := .offen
  /-- § 3 Abs 3 Z 2: Entscheidungsträger haben die gebotene und zumutbare Sorgfalt außer acht gelassen
      und dadurch die Tat ermöglicht oder wesentlich erleichtert. -/
  organisationsmangel : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach §§ 1 bis 3 VbVG. -/
inductive Ergebnis where
  /-- § 1 Abs 2 und 3: Das Gebilde ist kein Verband. -/
  | keinVerband
  /-- § 1 Abs 1 Satz 2: Finanzvergehen; das FinStrG entscheidet (nicht modelliert). -/
  | finanzvergehenNachFinStrG
  /-- § 3 Abs 1: Weder zu Gunsten des Verbandes noch Verletzung von Verbandspflichten. -/
  | keinBezugZumVerband
  /-- § 3 Abs 2 oder Abs 3: Der Täter ist weder Entscheidungsträger noch Mitarbeiter. -/
  | taeterGehoertNichtDazu
  /-- § 3 Abs 2 oder Abs 3 Z 1: Die Anknüpfungstat (Rechtswidrigkeit, Schuld, Vorsatz oder
      Sorgfaltswidrigkeit) fehlt. -/
  | anknuepfungstatFehlt
  /-- § 3 Abs 3 Z 2: Der Organisationsmangel fehlt. -/
  | organisationsmangelFehlt
  /-- § 3 Abs 2 oder Abs 3 Z 1: Der Täter ist Entscheidungsträger oder Mitarbeiter und der Bezug zum Verband liegt vor, aber ob die
      Anknüpfungstat vorliegt, ist nicht entschieden: Rechtswidrigkeit und Schuld (Entscheidungsträger) beziehungsweise
      Rechtswidrigkeit und Sorgfaltswidrigkeit oder Vorsatz (Mitarbeiter) hängen an offenen Wertungen (AP 177, AP 209c). Der Verband ist
      weder als verantwortlich festgestellt noch als nicht verantwortlich. Früher `schuldOffen`. Bewusst grob: Bei einem Mitarbeiter ohne
      Organisationsmangel (`Tat.organisationsmangel` ist `false`) ist der Verband in jeder Verfeinerung nicht verantwortlich, nur der Grund
      unterscheidet sich (`anknuepfungstatFehlt` gegen `organisationsmangelFehlt`); der Ausgang bleibt dort `anknuepfungstatOffen`, weil der
      Grund im Ergebnis steht (Monotonie und Exaktheit halten). -/
  | anknuepfungstatOffen
  /-- § 3 Abs 1 und 2: Der Verband ist für die Tat eines Entscheidungsträgers verantwortlich. -/
  | verantwortlichDurchEntscheidungstraeger
  /-- § 3 Abs 1 und 3: Der Verband ist für die Tat von Mitarbeitern verantwortlich. -/
  | verantwortlichDurchMitarbeiter
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Bezug zum Verband, alternativ (RS0132041). -/
def bezug (t : Tat) : Bool := t.zuGunsten || t.pflichtverletzung

/-- § 3 Abs 3 Z 1: Mitarbeitertat als Wertung: rechtswidrig, bei Vorsatzdelikten vorsätzlich (Tatsache), bei Fahrlässigkeitsdelikten
    sorgfaltswidrig (Wertung), Kleene-`und`. Ist eine der Voraussetzungen verneint, ist das Ergebnis `nein`, auch wenn die andere
    offen ist. -/
def mitarbeiterTatW (t : Tat) : Grundlagen.Wertung.Wertung :=
  if t.vorsatzdelikt then Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool t.mitarbeiterVorsatz) t.rechtswidrig
  else Grundlagen.Wertung.Wertung.und t.rechtswidrig t.mitarbeiterSorgfaltswidrig

/-- § 3 Abs 2: Tat eines Entscheidungsträgers als Wertung: rechtswidrig und schuldhaft, Kleene-`und`. Ist die Rechtswidrigkeit verneint
    (`nein`), fehlt die Anknüpfungstat, gleich wie die Schuld ausfällt. -/
def entscheidungstraegerTatW (t : Tat) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und t.rechtswidrig t.schuldhaft

/-- §§ 1 bis 3 VbVG: Prüfreihenfolge Verband, Finanzvergehen, Bezug (Abs 1), Täter, Anknüpfungstat,
    Organisationsmangel (nur Mitarbeiter). Bei der Anknüpfungstat entscheidet die Wertung (`entscheidungstraegerTatW`,
    `mitarbeiterTatW`): `ja` verantwortlich (Mitarbeiter: weiter zum Organisationsmangel), `nein` Anknüpfungstat fehlt, `offen`
    `anknuepfungstatOffen`. -/
def ergebnis (t : Tat) : Ergebnis :=
  if !istVerband t.gebilde then .keinVerband
  else if t.finanzvergehen then .finanzvergehenNachFinStrG
  else if !bezug t then .keinBezugZumVerband
  else if istEntscheidungstraeger t.taeter then
    (match entscheidungstraegerTatW t with
     | .ja => .verantwortlichDurchEntscheidungstraeger
     | .nein => .anknuepfungstatFehlt
     | .offen => .anknuepfungstatOffen)
  else if istMitarbeiter t.taeter then
    (match mitarbeiterTatW t with
     | .nein => .anknuepfungstatFehlt
     | .offen => .anknuepfungstatOffen
     | .ja => if !t.organisationsmangel then .organisationsmangelFehlt else .verantwortlichDurchMitarbeiter)
  else .taeterGehoertNichtDazu

/-- Steht fest, dass der Verband verantwortlich ist (egal wodurch)? `true` heißt: ja, es steht fest. `false` heißt **nicht** „nicht
    verantwortlich“: bei `anknuepfungstatOffen` ist es auch `false`, weil nichts entschieden ist (siehe `Ergebnis.anknuepfungstatOffen`); ob der Verband
    nicht verantwortlich ist oder die Frage offen ist, sagt `ergebnis`. -/
def verantwortlichFestgestellt (t : Tat) : Bool :=
  ergebnis t == .verantwortlichDurchEntscheidungstraeger ||
  ergebnis t == .verantwortlichDurchMitarbeiter

/-- Befund (RS0132041): Es ist gleichgültig, welche Variante des Abs 1 vorliegt; Vertauschen der
    beiden Voraussetzungen ändert nichts. -/
theorem abs1_alternativ (t : Tat) :
    ergebnis { t with zuGunsten := t.pflichtverletzung, pflichtverletzung := t.zuGunsten } = ergebnis t := by
  have h : bezug { t with zuGunsten := t.pflichtverletzung, pflichtverletzung := t.zuGunsten } = bezug t := by
    simp [bezug, Bool.or_comm]
  simp only [ergebnis, h]
  rfl

/-- Befund (§ 3 Abs 3 Z 1): Die Schuld des Mitarbeiters ist unerheblich. -/
theorem mitarbeiter_schuld_unerheblich (t : Tat) (h : istMitarbeiter t.taeter = true) (b : Grundlagen.Wertung.Wertung) :
    ergebnis { t with schuldhaft := b } = ergebnis t := by
  have : istEntscheidungstraeger t.taeter = false := by
    cases ht : t.taeter <;> simp_all [istEntscheidungstraeger, istMitarbeiter]
  simp [ergebnis, bezug, mitarbeiterTatW, this, h]

/-- Befund (§ 3 Abs 2): Ein nicht schuldhaft handelnder Entscheidungsträger löst die
    Verantwortlichkeit nicht aus (gleich wie die Rechtswidrigkeit ausfällt). -/
theorem entscheidungstraeger_braucht_schuld (t : Tat) (h : istEntscheidungstraeger t.taeter = true)
    (hs : t.schuldhaft = .nein) : verantwortlichFestgestellt t = false := by
  cases hg : istVerband t.gebilde <;> cases hf : t.finanzvergehen <;> cases hb : bezug t <;>
    cases hr : t.rechtswidrig <;>
    simp [verantwortlichFestgestellt, ergebnis, h, hs, hg, hf, hb, entscheidungstraegerTatW, hr, Grundlagen.Wertung.Wertung.und]

/-- **Satz (offene Wertung, AP 177, AP 209c):** Ist die Schuld offen und das Ergebnis dennoch nicht `anknuepfungstatOffen` (der Verband ist
    schon aus einem anderen Grund nicht verantwortlich: kein Verband, Finanzvergehen, kein Bezug, Rechtswidrigkeit verneint, Täter
    gehört nicht dazu, oder ein Mitarbeiter-Ausgang), so bleibt das Ergebnis bei jeder Entscheidung der Wertung gleich. Die Schuld muss
    dann nicht geklärt werden. -/
theorem ergebnis_schuld_offen_bleibt (t : Tat) (w : Grundlagen.Wertung.Wertung) (h : t.schuldhaft = .offen)
    (hb : ergebnis t ≠ .anknuepfungstatOffen) : ergebnis { t with schuldhaft := w } = ergebnis t := by
  have em : mitarbeiterTatW { t with schuldhaft := w } = mitarbeiterTatW t := rfl
  have eb : bezug { t with schuldhaft := w } = bezug t := rfl
  unfold ergebnis at hb ⊢
  dsimp only
  rw [em, eb]
  unfold entscheidungstraegerTatW at hb ⊢
  dsimp only at hb ⊢
  rw [h] at hb
  cases hV : istVerband t.gebilde <;> cases hF : t.finanzvergehen <;> cases hE : istEntscheidungstraeger t.taeter <;>
    cases hB : bezug t <;> cases hr : t.rechtswidrig <;> cases w <;>
    simp_all [Grundlagen.Wertung.Wertung.und]

/-- **Satz (feststehend schlägt offen, § 3 Abs 2 und Abs 3 Z 1):** Ist die Rechtswidrigkeit verneint, fehlt die Anknüpfungstat bei
    jedem Täter, der Entscheidungsträger oder Mitarbeiter ist (und bei vorliegendem Bezug zu einem Verband, ohne Finanzvergehen), auch
    wenn Schuld und Sorgfaltswidrigkeit offen sind. -/
theorem ergebnis_feststehend_schlaegt_offen (t : Tat) (hv : istVerband t.gebilde = true) (hf : t.finanzvergehen = false)
    (hb : bezug t = true) (hr : t.rechtswidrig = .nein)
    (ht : istEntscheidungstraeger t.taeter = true ∨ istMitarbeiter t.taeter = true) :
    ergebnis t = .anknuepfungstatFehlt := by
  have hne : ∀ s : Stellung, istMitarbeiter s = true → istEntscheidungstraeger s = false := by
    intro s; cases s <;> simp [istEntscheidungstraeger, istMitarbeiter]
  rcases ht with ht | ht
  · simp [ergebnis, hv, hf, hb, ht, entscheidungstraegerTatW, hr, Grundlagen.Wertung.Wertung.und]
  · have he : istEntscheidungstraeger t.taeter = false := hne _ ht
    cases hvd : t.vorsatzdelikt <;>
      simp [ergebnis, hv, hf, hb, he, ht, mitarbeiterTatW, hr, hvd, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]
    cases t.mitarbeiterVorsatz <;> rfl

/-- Befund (§ 3 Abs 2 gegen Abs 3 Z 2): Bei der Tat eines Entscheidungsträgers ist ein
    Organisationsmangel für die Verantwortlichkeit unerheblich. -/
theorem organisationsmangel_nur_bei_mitarbeitern (t : Tat) (h : istEntscheidungstraeger t.taeter = true)
    (b : Bool) : ergebnis { t with organisationsmangel := b } = ergebnis t := by
  simp [ergebnis, bezug, h, entscheidungstraegerTatW]

/-- Befund (§ 3 Abs 3 Z 2): Bei der Tat eines Mitarbeiters ist der Organisationsmangel unverzichtbar. -/
theorem mitarbeitertat_braucht_organisationsmangel (t : Tat) (h : istMitarbeiter t.taeter = true)
    (hm : t.organisationsmangel = false) : verantwortlichFestgestellt t = false := by
  have : istEntscheidungstraeger t.taeter = false := by
    cases ht : t.taeter <;> simp_all [istEntscheidungstraeger, istMitarbeiter]
  cases hg : istVerband t.gebilde <;> cases hf : t.finanzvergehen <;> cases hb : bezug t <;>
    cases hm2 : mitarbeiterTatW t <;>
    simp [verantwortlichFestgestellt, ergebnis, this, h, hm, hg, hf, hb, hm2]

/-- Befund (§ 3 Abs 3 Z 1): Bei einem Vorsatzdelikt genügt ein bloß fahrlässig handelnder Mitarbeiter
    nicht. -/
theorem vorsatzdelikt_braucht_vorsatz_des_mitarbeiters (t : Tat) (h : istMitarbeiter t.taeter = true)
    (hv : t.vorsatzdelikt = true) (hm : t.mitarbeiterVorsatz = false) : verantwortlichFestgestellt t = false := by
  have : istEntscheidungstraeger t.taeter = false := by
    cases ht : t.taeter <;> simp_all [istEntscheidungstraeger, istMitarbeiter]
  cases hg : istVerband t.gebilde <;> cases hf : t.finanzvergehen <;> cases hb : bezug t <;>
    simp [verantwortlichFestgestellt, ergebnis, this, h, hv, hm, hg, hf, hb, mitarbeiterTatW, Grundlagen.Wertung.Wertung.und,
      Grundlagen.Wertung.Wertung.ofBool]

/-! ## Nicht-Leerheit: jeder Ausgang kommt vor -/

/-- Ein Beispiel für jeden Konstruktor von `Ergebnis`. Wo die Rechtswidrigkeit oder die Sorgfaltswidrigkeit nötig ist und nicht schon
    anderes entscheidet, steht die Annahme ausdrücklich im Beispiel (`rechtswidrig := .ja`, …): Die Voreinstellung ist `offen`. -/
theorem beispiele_ergebnis :
    ergebnis { gebilde := .einzelunternehmer, taeter := .vertretungsbefugt, zuGunsten := true }
      = .keinVerband ∧
    ergebnis { finanzvergehen := true, taeter := .vertretungsbefugt, zuGunsten := true }
      = .finanzvergehenNachFinStrG ∧
    ergebnis { taeter := .vertretungsbefugt } = .keinBezugZumVerband ∧
    ergebnis { taeter := .dritter, zuGunsten := true } = .taeterGehoertNichtDazu ∧
    ergebnis { taeter := .vertretungsbefugt, zuGunsten := true, schuldhaft := .nein }
      = .anknuepfungstatFehlt ∧
    ergebnis { taeter := .vertretungsbefugt, zuGunsten := true } = .anknuepfungstatOffen ∧
    ergebnis { taeter := .arbeitsverhaeltnis, pflichtverletzung := true, mitarbeiterSorgfaltswidrig := .nein }
      = .anknuepfungstatFehlt ∧
    ergebnis { taeter := .arbeitsverhaeltnis, pflichtverletzung := true, rechtswidrig := .ja,
               mitarbeiterSorgfaltswidrig := .ja } = .organisationsmangelFehlt ∧
    ergebnis { taeter := .vertretungsbefugt, zuGunsten := true, rechtswidrig := .ja, schuldhaft := .ja }
      = .verantwortlichDurchEntscheidungstraeger ∧
    ergebnis { taeter := .ueberlassen, zuGunsten := true, rechtswidrig := .ja, mitarbeiterSorgfaltswidrig := .ja,
               organisationsmangel := true } = .verantwortlichDurchMitarbeiter := by
  decide

/-- **Beispiel (was bei offener Schuld feststeht, AP 177, AP 209c):** Ohne Bezug zum Verband, bei verneinter Rechtswidrigkeit oder bei
    einem Täter, der nicht dazugehört, ist das Ergebnis schon bei offener Schuld festgelegt und bleibt bei jeder Entscheidung gleich
    (`ergebnis_schuld_offen_bleibt`); die Verantwortlichkeit ist dann in jedem Fall nicht festgestellt (`verantwortlichFestgestellt` ist
    `false`). Mit Bezug und bejahter Rechtswidrigkeit hängt sie an der Schuld: `ja` verantwortlich, `nein` Anknüpfungstat fehlt, `offen`
    `anknuepfungstatOffen`; bei offener Rechtswidrigkeit auch bei bejahter Schuld. -/
theorem beispiele_schuld_offen :
    let t : Tat := { taeter := .vertretungsbefugt }
    ergebnis t = .keinBezugZumVerband ∧ ergebnis { t with schuldhaft := .ja } = .keinBezugZumVerband ∧
    ergebnis { t with schuldhaft := .nein } = .keinBezugZumVerband ∧
    ergebnis { t with zuGunsten := true, rechtswidrig := .nein } = .anknuepfungstatFehlt ∧
    ergebnis { t with zuGunsten := true, rechtswidrig := .nein, schuldhaft := .ja } = .anknuepfungstatFehlt ∧
    ergebnis { t with zuGunsten := true } = .anknuepfungstatOffen ∧
    ergebnis { t with zuGunsten := true, rechtswidrig := .ja } = .anknuepfungstatOffen ∧
    ergebnis { t with zuGunsten := true, schuldhaft := .ja } = .anknuepfungstatOffen ∧
    ergebnis { t with zuGunsten := true, rechtswidrig := .ja, schuldhaft := .ja } = .verantwortlichDurchEntscheidungstraeger ∧
    ergebnis { t with zuGunsten := true, rechtswidrig := .ja, schuldhaft := .nein } = .anknuepfungstatFehlt ∧
    verantwortlichFestgestellt { t with zuGunsten := true } = false := by
  decide

/-- `ergebnis_schuld_offen_bleibt` angewendet (Nicht-Leerheit der Annahmen: Schuld offen, Ergebnis nicht `anknuepfungstatOffen`). -/
example : ergebnis { taeter := .vertretungsbefugt, schuldhaft := .ja } = ergebnis { taeter := .vertretungsbefugt } :=
  ergebnis_schuld_offen_bleibt { taeter := .vertretungsbefugt } .ja rfl (by decide)

/-- Nicht-Leerheit zu § 1: jedes Gebilde, Ausnahmen mit und ohne Vollziehung bzw. Seelsorge. -/
theorem beispiele_verband :
    istVerband .juristischePerson = true ∧ istVerband .eingetragenePersonengesellschaft = true ∧
    istVerband .eewiv = true ∧ istVerband .einzelunternehmer = false ∧
    istVerband .nichtEingetragenePersonengesellschaft = false ∧ istVerband .verlassenschaft = false ∧
    istVerband (.oeffentlichRechtlich true) = false ∧ istVerband (.oeffentlichRechtlich false) = true ∧
    istVerband (.kirche true) = false ∧ istVerband (.kirche false) = true := by
  decide

/-- Nicht-Leerheit zu § 2: jede Stellung wird eingeordnet. -/
theorem beispiele_stellung :
    istEntscheidungstraeger .kontrolle = true ∧ istEntscheidungstraeger .massgeblicherEinfluss = true ∧
    istMitarbeiter .heimarbeitOderArbeitnehmerAehnlich = true ∧
    istMitarbeiter .oeffentlichRechtlichesDienstverhaeltnis = true ∧
    istEntscheidungstraeger .dritter = false ∧ istMitarbeiter .dritter = false := by
  decide

/-! ## Offene Wertungen: Rechtswidrigkeit, Schuld, Sorgfaltswidrigkeit -/

open Grundlagen.Wertung (Wertung)

/-- **Satz (Verhalten wie bisher):** Sind Rechtswidrigkeit und Sorgfaltswidrigkeit entschieden, rechnet `ergebnis` wie die frühere
    Bool-Fassung (`rechtswidrig` und `mitarbeiterSorgfaltswidrig : Bool`, `ja` als `true`); die Schuld war schon eine Wertung. -/
theorem ergebnis_wie_bisher (t : Tat) (h1 : t.rechtswidrig ≠ .offen) (h2 : t.mitarbeiterSorgfaltswidrig ≠ .offen) :
    ergebnis t =
      if !istVerband t.gebilde then .keinVerband
      else if t.finanzvergehen then .finanzvergehenNachFinStrG
      else if !bezug t then .keinBezugZumVerband
      else if istEntscheidungstraeger t.taeter then
        (if !decide (t.rechtswidrig = .ja) then .anknuepfungstatFehlt
         else match t.schuldhaft with
           | .ja => .verantwortlichDurchEntscheidungstraeger
           | .nein => .anknuepfungstatFehlt
           | .offen => .anknuepfungstatOffen)
      else if istMitarbeiter t.taeter then
        (if !(decide (t.rechtswidrig = .ja) &&
            (if t.vorsatzdelikt then t.mitarbeiterVorsatz else decide (t.mitarbeiterSorgfaltswidrig = .ja)))
          then .anknuepfungstatFehlt
         else if !t.organisationsmangel then .organisationsmangelFehlt else .verantwortlichDurchMitarbeiter)
      else .taeterGehoertNichtDazu := by
  have hr : t.rechtswidrig = .ja ∨ t.rechtswidrig = .nein := by
    cases h : t.rechtswidrig <;> simp_all
  have hm : t.mitarbeiterSorgfaltswidrig = .ja ∨ t.mitarbeiterSorgfaltswidrig = .nein := by
    cases h : t.mitarbeiterSorgfaltswidrig <;> simp_all
  unfold ergebnis entscheidungstraegerTatW mitarbeiterTatW
  rcases hr with hr | hr <;> rcases hm with hm | hm <;>
    simp only [hr, hm, Wertung.und, Wertung.ofBool] <;>
    cases t.vorsatzdelikt <;> cases t.mitarbeiterVorsatz <;> cases t.organisationsmangel <;> cases t.schuldhaft <;>
    simp

/-- Die Tat als Eingabe: `t'` verfeinert `t`, wenn es sich nur in den drei Wertungen `rechtswidrig`, `schuldhaft` und
    `mitarbeiterSorgfaltswidrig` unterscheidet und diese verfeinert; entschieden heißt: keine der drei ist `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Tat :=
  ⟨fun t t' => ∃ r s m, t' = { t with rechtswidrig := r, schuldhaft := s, mitarbeiterSorgfaltswidrig := m } ∧
      Wertung.Verfeinert t.rechtswidrig r ∧ Wertung.Verfeinert t.schuldhaft s ∧
      Wertung.Verfeinert t.mitarbeiterSorgfaltswidrig m,
   fun t => t.rechtswidrig ≠ .offen ∧ t.schuldhaft ≠ .offen ∧ t.mitarbeiterSorgfaltswidrig ≠ .offen⟩

/-- Das Ergebnis als flacher Ergebnistyp mit dem Offen-Ausgang `Ergebnis.anknuepfungstatOffen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Ergebnis :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ergebnis.anknuepfungstatOffen

/-- Hilfsdefinition: Die Anknüpfungstat wird überhaupt geprüft (Verband, kein Finanzvergehen, Bezug, Entscheidungsträger oder
    Mitarbeiter). Eine Tatsache, keine Wertung. -/
private def anknuepfungMoeglich (t : Tat) : Bool :=
  istVerband t.gebilde && !t.finanzvergehen && bezug t && (istEntscheidungstraeger t.taeter || istMitarbeiter t.taeter)

/-- Hilfsdefinition: Die Anknüpfung als eine Wertung: Wird sie nicht geprüft, `nein`; sonst die Tat des Entscheidungsträgers
    (`entscheidungstraegerTatW`) beziehungsweise des Mitarbeiters (`mitarbeiterTatW`). -/
private def anknuepfungW (t : Tat) : Wertung :=
  Wertung.und (Wertung.ofBool (anknuepfungMoeglich t))
    (if istEntscheidungstraeger t.taeter then entscheidungstraegerTatW t else mitarbeiterTatW t)

/-- Hilfsdefinition: Ergebnis bei bejahter Anknüpfung. -/
private def ergebnisJa (t : Tat) : Ergebnis :=
  if istEntscheidungstraeger t.taeter then .verantwortlichDurchEntscheidungstraeger
  else if !t.organisationsmangel then .organisationsmangelFehlt else .verantwortlichDurchMitarbeiter

/-- Hilfsdefinition: Ergebnis bei verneinter Anknüpfung oder wenn sie nicht geprüft wird. -/
private def ergebnisNein (t : Tat) : Ergebnis :=
  if !istVerband t.gebilde then .keinVerband
  else if t.finanzvergehen then .finanzvergehenNachFinStrG
  else if !bezug t then .keinBezugZumVerband
  else if istEntscheidungstraeger t.taeter || istMitarbeiter t.taeter then .anknuepfungstatFehlt
  else .taeterGehoertNichtDazu

/-- Hilfssatz: `ergebnis` ist die Auswahl nach der einen Wertung `anknuepfungW`. -/
private theorem ergebnis_eq_match (t : Tat) :
    ergebnis t = match anknuepfungW t with
      | .ja => ergebnisJa t
      | .nein => ergebnisNein t
      | .offen => .anknuepfungstatOffen := by
  have hnb : istMitarbeiter t.taeter = true → istEntscheidungstraeger t.taeter = false := by
    cases t.taeter <;> simp [istEntscheidungstraeger, istMitarbeiter]
  unfold ergebnis anknuepfungW anknuepfungMoeglich ergebnisJa ergebnisNein
  generalize entscheidungstraegerTatW t = wE
  generalize mitarbeiterTatW t = wM
  generalize istVerband t.gebilde = V
  generalize t.finanzvergehen = F
  generalize bezug t = B
  generalize t.organisationsmangel = O
  cases hE : istEntscheidungstraeger t.taeter <;> cases hM : istMitarbeiter t.taeter
  · cases V <;> cases F <;> cases B <;> cases wE <;> cases wM <;> cases O <;> simp [Wertung.und, Wertung.ofBool]
  · cases V <;> cases F <;> cases B <;> cases wE <;> cases wM <;> cases O <;> simp [Wertung.und, Wertung.ofBool]
  · cases V <;> cases F <;> cases B <;> cases wE <;> cases wM <;> cases O <;> simp [Wertung.und, Wertung.ofBool]
  · have := hnb hM; simp_all

/-- Hilfssatz: Die Anknüpfung als Funktion der drei Wertungen (feste Tatsachen `t`, Wertungen `p`). -/
private def anknuepfG (t : Tat) (p : Wertung × Wertung × Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (anknuepfungMoeglich t))
    (if istEntscheidungstraeger t.taeter then Wertung.und p.1 p.2.1
     else if t.vorsatzdelikt then Wertung.und (Wertung.ofBool t.mitarbeiterVorsatz) p.1
     else Wertung.und p.1 p.2.2)

/-- Hilfssatz: Zu festen Tatsachen ist die Anknüpfung exakt in den drei Wertungen (aus den Kombinatoren: `Exakt.ofBool_und`,
    `Exakt.prod_und`, `Exakt.fst`, `Exakt.snd`, `exakt_wertung`: jede Wertung geht höchstens einmal ein). -/
private theorem anknuepfG_exakt (t : Tat) : Grundlagen.WertungSchnittstelle.Exakt (anknuepfG t) := by
  have hrefl : ∀ w : Wertung, Wertung.Verfeinert w w := Wertung.verfeinert_refl
  have hrefl2 : ∀ q : Wertung × Wertung, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert q q :=
    fun q => ⟨hrefl _, hrefl _⟩
  unfold anknuepfG
  refine Grundlagen.WertungSchnittstelle.Exakt.ofBool_und _ ?_
  by_cases hE : istEntscheidungstraeger t.taeter = true
  · simp only [hE, ↓reduceIte]
    exact Grundlagen.WertungSchnittstelle.Exakt.prod_und (f := fun w : Wertung => w)
      (g := fun q : Wertung × Wertung => q.1) hrefl hrefl2 Grundlagen.WertungSchnittstelle.exakt_wertung
      (Grundlagen.WertungSchnittstelle.Exakt.fst hrefl Grundlagen.WertungSchnittstelle.exakt_wertung)
  · simp only [hE]
    by_cases hv : t.vorsatzdelikt = true
    · simp only [hv, ↓reduceIte]
      exact Grundlagen.WertungSchnittstelle.Exakt.ofBool_und (f := fun p : Wertung × Wertung × Wertung => p.1) _
        (Grundlagen.WertungSchnittstelle.Exakt.fst hrefl2 Grundlagen.WertungSchnittstelle.exakt_wertung)
    · simp only [hv]
      exact Grundlagen.WertungSchnittstelle.Exakt.prod_und (f := fun w : Wertung => w)
        (g := fun q : Wertung × Wertung => q.2) hrefl hrefl2 Grundlagen.WertungSchnittstelle.exakt_wertung
        (Grundlagen.WertungSchnittstelle.Exakt.snd hrefl Grundlagen.WertungSchnittstelle.exakt_wertung)

/-- Hilfssatz: Zu festen Tatsachen ist die Anknüpfung monoton in den drei Wertungen. -/
private theorem anknuepfG_monoton (t : Tat) : Grundlagen.WertungSchnittstelle.Monoton (anknuepfG t) := by
  rintro p p' ⟨h1, h2, h3⟩
  unfold anknuepfG
  refine Wertung.und_mono (Wertung.verfeinert_refl _) ?_
  by_cases hE : istEntscheidungstraeger t.taeter = true
  · simp only [hE, ↓reduceIte]; exact Wertung.und_mono h1 h2
  · simp only [hE]
    by_cases hv : t.vorsatzdelikt = true
    · simp only [hv, ↓reduceIte]; exact Wertung.und_mono (Wertung.verfeinert_refl _) h1
    · simp only [hv]; exact Wertung.und_mono h1 h3

/-- Hilfssatz: Die Anknüpfung (`anknuepfungW`) ist monoton und exakt, aus `Exakt.zerlegt` und `Monoton.zerlegt` mit den drei Wertungen
    als Eingabe und den Tatsachen (Verband, Bezug, Stellung, Vorsatz) als feste Parameter. -/
private theorem anknuepfungW_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton anknuepfungW ∧ Grundlagen.WertungSchnittstelle.Exakt anknuepfungW := by
  have hfix : ∀ t t' : Tat, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert t t' → anknuepfG t' = anknuepfG t := by
    rintro t _ ⟨r, s, m, rfl, _⟩; rfl
  have hW : ∀ t : Tat, anknuepfungW t = anknuepfG t (t.rechtswidrig, t.schuldhaft, t.mitarbeiterSorgfaltswidrig) := by
    intro t
    unfold anknuepfungW anknuepfG mitarbeiterTatW entscheidungstraegerTatW
    cases istEntscheidungstraeger t.taeter <;> cases t.vorsatzdelikt <;> rfl
  have e1 : Grundlagen.WertungSchnittstelle.Exakt
      (fun t : Tat => anknuepfG t (t.rechtswidrig, t.schuldhaft, t.mitarbeiterSorgfaltswidrig)) :=
    Grundlagen.WertungSchnittstelle.Exakt.zerlegt (g := anknuepfG)
      (r := fun t : Tat => (t.rechtswidrig, t.schuldhaft, t.mitarbeiterSorgfaltswidrig)) anknuepfG_exakt hfix
      (fun t c h => ⟨{ t with rechtswidrig := c.1, schuldhaft := c.2.1, mitarbeiterSorgfaltswidrig := c.2.2 },
        ⟨c.1, c.2.1, c.2.2, rfl, h.1, h.2.1, h.2.2⟩, rfl⟩)
  have m1 : Grundlagen.WertungSchnittstelle.Monoton
      (fun t : Tat => anknuepfG t (t.rechtswidrig, t.schuldhaft, t.mitarbeiterSorgfaltswidrig)) :=
    Grundlagen.WertungSchnittstelle.Monoton.zerlegt (g := anknuepfG)
      (r := fun t : Tat => (t.rechtswidrig, t.schuldhaft, t.mitarbeiterSorgfaltswidrig)) anknuepfG_monoton hfix
      (by rintro t _ ⟨r, s, m, rfl, h1, h2, h3⟩; exact ⟨h1, h2, h3⟩)
  have hfun : anknuepfungW = fun t : Tat => anknuepfG t (t.rechtswidrig, t.schuldhaft, t.mitarbeiterSorgfaltswidrig) :=
    funext hW
  rw [hfun]
  exact ⟨m1, e1⟩

/-- **Satz (Monotonie und Exaktheit, `ergebnis`, Schnittstelle):** Entscheidet man Rechtswidrigkeit, Schuld oder Sorgfaltswidrigkeit,
    verfeinert sich das Ergebnis: `anknuepfungstatOffen` darf sich entscheiden, Entschiedenes bleibt. Und es ist genau dann
    `anknuepfungstatOffen`, wenn zwei Verfeinerungen verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`): eine
    verantwortlich (oder beim Mitarbeiter bis zum Organisationsmangel geprüft), eine mit fehlender Anknüpfungstat. Der Beweis folgt aus
    `Grundlagen.WertungSchnittstelle.flach_monoton_exakt` und der Zerlegung der Anknüpfung (jede der drei Wertungen geht höchstens
    einmal ein). -/
theorem ergebnis_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton ergebnis ∧ Grundlagen.WertungSchnittstelle.Exakt ergebnis := by
  obtain ⟨hm, he⟩ := anknuepfungW_monoton_exakt
  have hmoeglich : ∀ t : Tat, anknuepfungW t = .offen → anknuepfungMoeglich t = true := by
    intro t h
    unfold anknuepfungW at h
    cases hb : anknuepfungMoeglich t
    · simp [hb, Wertung.und, Wertung.ofBool] at h
    · rfl
  exact Grundlagen.WertungSchnittstelle.flach_monoton_exakt Ergebnis.anknuepfungstatOffen anknuepfungW ergebnisJa ergebnisNein
    ergebnis_eq_match hm he
    (by rintro t _ ⟨r, s, m, rfl, _⟩; rfl) (by rintro t _ ⟨r, s, m, rfl, _⟩; rfl)
    (fun t => by unfold ergebnisJa; split <;> (try split) <;> simp)
    (fun t => by unfold ergebnisNein; split <;> (try split) <;> (try split) <;> (try split) <;> simp)
    (fun t h => by
      have hb := hmoeglich t h
      unfold anknuepfungMoeglich at hb
      simp only [Bool.and_eq_true, Bool.not_eq_true'] at hb
      obtain ⟨⟨⟨hv, hf⟩, hbz⟩, hs⟩ := hb
      have hY : ergebnisNein t = .anknuepfungstatFehlt := by
        simp [ergebnisNein, hv, hf, hbz, hs]
      rw [hY]
      unfold ergebnisJa
      split <;> (try split) <;> simp)

/-- **Satz (Monotonie, `ergebnis`):** Aus `ergebnis_monoton_exakt`. -/
theorem ergebnis_monoton : Grundlagen.WertungSchnittstelle.Monoton ergebnis := ergebnis_monoton_exakt.1

/-- **Satz (Exaktheit, `ergebnis`):** Aus `ergebnis_monoton_exakt`. -/
theorem ergebnis_exakt : Grundlagen.WertungSchnittstelle.Exakt ergebnis := ergebnis_monoton_exakt.2

/-- **Satz (Vollständigkeit, `ergebnis`, Schnittstelle):** Sind Rechtswidrigkeit, Schuld und Sorgfaltswidrigkeit entschieden, ist das
    Ergebnis nie `anknuepfungstatOffen`. -/
theorem ergebnis_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig ergebnis :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig
    (by rintro t _ ⟨h1, h2, h3⟩ ⟨r, s, m, rfl, hr, hs, hm⟩
        rw [← Wertung.gleich_wenn_bestimmt hr h1, ← Wertung.gleich_wenn_bestimmt hs h2,
          ← Wertung.gleich_wenn_bestimmt hm h3])
    ergebnis_exakt

/-- **Beispiel (offene Wertungen, AP 209c):** Mit der Voreinstellung (alle drei Wertungen offen) ist die Verantwortlichkeit bei
    Bezug zum Verband offen, beim Entscheidungsträger wie beim Mitarbeiter, bei Vorsatzdelikten des Mitarbeiters aber nur wegen der
    Rechtswidrigkeit. Die Rechtswidrigkeit allein reicht nicht (ja, Schuld offen: offen); verneint sie, fehlt die Anknüpfungstat
    (`nein` schlägt offen). Ein Mitarbeiter braucht bei Fahrlässigkeit die Sorgfaltswidrigkeit; fehlt sie (`nein`), fehlt die
    Anknüpfungstat, auch bei offener Rechtswidrigkeit. Ohne Bezug, ohne Verband oder bei einem Dritten bleibt es bei den
    Tatsachenausgängen, auch bei offenen Wertungen. -/
theorem ergebnis_offen_beispiele :
    ({ taeter := .vertretungsbefugt } : Tat).rechtswidrig = .offen ∧
    ({ taeter := .vertretungsbefugt } : Tat).mitarbeiterSorgfaltswidrig = .offen ∧
    ergebnis { taeter := .vertretungsbefugt, zuGunsten := true } = .anknuepfungstatOffen ∧
    ergebnis { taeter := .arbeitsverhaeltnis, zuGunsten := true } = .anknuepfungstatOffen ∧
    ergebnis { taeter := .arbeitsverhaeltnis, zuGunsten := true, vorsatzdelikt := true, mitarbeiterVorsatz := true }
      = .anknuepfungstatOffen ∧
    ergebnis { taeter := .arbeitsverhaeltnis, zuGunsten := true, vorsatzdelikt := true, mitarbeiterVorsatz := true,
               rechtswidrig := .ja, organisationsmangel := true } = .verantwortlichDurchMitarbeiter ∧
    ergebnis { taeter := .arbeitsverhaeltnis, zuGunsten := true, vorsatzdelikt := true, mitarbeiterVorsatz := false }
      = .anknuepfungstatFehlt ∧
    ergebnis { taeter := .arbeitsverhaeltnis, zuGunsten := true, rechtswidrig := .ja, mitarbeiterSorgfaltswidrig := .ja,
               organisationsmangel := true } = .verantwortlichDurchMitarbeiter ∧
    ergebnis { taeter := .arbeitsverhaeltnis, zuGunsten := true, rechtswidrig := .ja, mitarbeiterSorgfaltswidrig := .nein }
      = .anknuepfungstatFehlt ∧
    ergebnis { taeter := .arbeitsverhaeltnis, zuGunsten := true, mitarbeiterSorgfaltswidrig := .nein }
      = .anknuepfungstatFehlt ∧
    ergebnis { taeter := .arbeitsverhaeltnis, zuGunsten := true, rechtswidrig := .nein, mitarbeiterSorgfaltswidrig := .ja }
      = .anknuepfungstatFehlt ∧
    ergebnis { taeter := .arbeitsverhaeltnis, zuGunsten := true, rechtswidrig := .ja, mitarbeiterSorgfaltswidrig := .ja }
      = .organisationsmangelFehlt ∧
    ergebnis { taeter := .arbeitsverhaeltnis, zuGunsten := true, rechtswidrig := .ja } = .anknuepfungstatOffen ∧
    ergebnis { taeter := .vertretungsbefugt, zuGunsten := true, rechtswidrig := .nein } = .anknuepfungstatFehlt ∧
    ergebnis { taeter := .vertretungsbefugt, zuGunsten := true, rechtswidrig := .ja } = .anknuepfungstatOffen ∧
    ergebnis { taeter := .vertretungsbefugt, zuGunsten := true, rechtswidrig := .ja, schuldhaft := .ja }
      = .verantwortlichDurchEntscheidungstraeger ∧
    ergebnis { taeter := .dritter, zuGunsten := true } = .taeterGehoertNichtDazu ∧
    ergebnis { taeter := .vertretungsbefugt } = .keinBezugZumVerband := by
  decide

end AustrianLawLean.VbVG.Verantwortlichkeit
