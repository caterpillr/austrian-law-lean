import AustrianLawLean.Grundlagen.Wertung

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
`ergebnis` den Ausgang `schuldOffen` (weder verantwortlich noch nicht verantwortlich), `verantwortlichFestgestellt` ist dann `false` im Sinn
von „nicht festgestellt“ (nicht „nicht verantwortlich“). Steht schon ohne die Schuld fest, dass der Verband nicht verantwortlich ist (kein Verband, kein Bezug, keine
Rechtswidrigkeit …), bleibt es bei jeder Entscheidung dabei (`ergebnis_schuld_offen_bleibt`).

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
  /-- § 3 Abs 2 und Abs 3 Z 1: Der Täter hat den Tatbestand rechtswidrig verwirklicht. -/
  rechtswidrig : Bool := true
  /-- § 3 Abs 2: Der Täter hat schuldhaft gehandelt (Wertung; seit AP 177 `Wertung`, Voreinstellung `offen`, früher `Bool := true`;
      zählt nur bei Entscheidungsträgern). -/
  schuldhaft : Grundlagen.Wertung.Wertung := .offen
  /-- § 3 Abs 3 Z 1: Die Straftat setzt vorsätzliches Handeln voraus (sonst: Fahrlässigkeitsdelikt). -/
  vorsatzdelikt : Bool := false
  /-- § 3 Abs 3 Z 1: Der Mitarbeiter hat vorsätzlich gehandelt. -/
  mitarbeiterVorsatz : Bool := false
  /-- § 3 Abs 3 Z 1: Mitarbeiter haben die gebotene Sorgfalt außer acht gelassen. -/
  mitarbeiterSorgfaltswidrig : Bool := false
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
  /-- § 3 Abs 2: Der Täter ist Entscheidungsträger, Bezug zum Verband und Rechtswidrigkeit liegen vor, aber ob er schuldhaft gehandelt
      hat, ist nicht entschieden (AP 177): Der Verband ist weder als verantwortlich festgestellt noch als nicht verantwortlich. -/
  | schuldOffen
  /-- § 3 Abs 1 und 2: Der Verband ist für die Tat eines Entscheidungsträgers verantwortlich. -/
  | verantwortlichDurchEntscheidungstraeger
  /-- § 3 Abs 1 und 3: Der Verband ist für die Tat von Mitarbeitern verantwortlich. -/
  | verantwortlichDurchMitarbeiter
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Bezug zum Verband, alternativ (RS0132041). -/
def bezug (t : Tat) : Bool := t.zuGunsten || t.pflichtverletzung

/-- § 3 Abs 3 Z 1: Mitarbeitertat: rechtswidrig, bei Vorsatzdelikten vorsätzlich, bei
    Fahrlässigkeitsdelikten sorgfaltswidrig. -/
def mitarbeiterTatErfuellt (t : Tat) : Bool :=
  t.rechtswidrig && (if t.vorsatzdelikt then t.mitarbeiterVorsatz else t.mitarbeiterSorgfaltswidrig)

/-- § 3 Abs 2: Tat eines Entscheidungsträgers, Bezug liegt vor: Rechtswidrigkeit und Schuld. Ohne Rechtswidrigkeit fehlt die
    Anknüpfungstat; die Schuld ist `ja` (verantwortlich), `nein` (Anknüpfungstat fehlt) oder `offen` (`schuldOffen`). -/
def schuldErgebnis (rechtswidrig : Bool) (schuld : Grundlagen.Wertung.Wertung) : Ergebnis :=
  if !rechtswidrig then .anknuepfungstatFehlt
  else match schuld with
    | .ja => .verantwortlichDurchEntscheidungstraeger
    | .nein => .anknuepfungstatFehlt
    | .offen => .schuldOffen

/-- §§ 1 bis 3 VbVG: Prüfreihenfolge Verband, Finanzvergehen, Bezug (Abs 1), Täter, Anknüpfungstat,
    Organisationsmangel (nur Mitarbeiter). -/
def ergebnis (t : Tat) : Ergebnis :=
  if !istVerband t.gebilde then .keinVerband
  else if t.finanzvergehen then .finanzvergehenNachFinStrG
  else if !bezug t then .keinBezugZumVerband
  else if istEntscheidungstraeger t.taeter then
    schuldErgebnis t.rechtswidrig t.schuldhaft
  else if istMitarbeiter t.taeter then
    (if !mitarbeiterTatErfuellt t then .anknuepfungstatFehlt
     else if !t.organisationsmangel then .organisationsmangelFehlt
     else .verantwortlichDurchMitarbeiter)
  else .taeterGehoertNichtDazu

/-- Steht fest, dass der Verband verantwortlich ist (egal wodurch)? `true` heißt: ja, es steht fest. `false` heißt **nicht** „nicht
    verantwortlich“: bei `schuldOffen` ist es auch `false`, weil nichts entschieden ist (siehe `Ergebnis.schuldOffen`); ob der Verband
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
  simp [ergebnis, bezug, mitarbeiterTatErfuellt, this, h]

/-- Befund (§ 3 Abs 2): Ein nicht schuldhaft handelnder Entscheidungsträger löst die
    Verantwortlichkeit nicht aus. -/
theorem entscheidungstraeger_braucht_schuld (t : Tat) (h : istEntscheidungstraeger t.taeter = true)
    (hs : t.schuldhaft = .nein) : verantwortlichFestgestellt t = false := by
  cases hg : istVerband t.gebilde <;> cases hf : t.finanzvergehen <;> cases hb : bezug t <;>
    cases hr : t.rechtswidrig <;> simp [verantwortlichFestgestellt, ergebnis, h, hs, hg, hf, hb, schuldErgebnis, hr]

/-- **Satz (offene Wertung, AP 177):** Ist die Schuld offen und das Ergebnis dennoch nicht `schuldOffen` (der Verband ist schon aus
    einem anderen Grund nicht verantwortlich: kein Verband, Finanzvergehen, kein Bezug, keine Rechtswidrigkeit, Täter gehört nicht
    dazu, oder ein Mitarbeiter-Ausgang), so bleibt das Ergebnis bei jeder Entscheidung der Wertung gleich. Die Schuld muss dann nicht
    geklärt werden. -/
theorem ergebnis_schuld_offen_bleibt (t : Tat) (w : Grundlagen.Wertung.Wertung) (h : t.schuldhaft = .offen)
    (hb : ergebnis t ≠ .schuldOffen) : ergebnis { t with schuldhaft := w } = ergebnis t := by
  have em : mitarbeiterTatErfuellt { t with schuldhaft := w } = mitarbeiterTatErfuellt t := rfl
  have eb : bezug { t with schuldhaft := w } = bezug t := rfl
  unfold ergebnis at hb ⊢
  dsimp only
  rw [em, eb]
  rw [h] at hb
  cases hV : istVerband t.gebilde <;> cases hF : t.finanzvergehen <;> cases hE : istEntscheidungstraeger t.taeter <;>
    cases hB : bezug t <;> cases hr : t.rechtswidrig <;> cases w <;> simp_all [schuldErgebnis]

/-- Befund (§ 3 Abs 2 gegen Abs 3 Z 2): Bei der Tat eines Entscheidungsträgers ist ein
    Organisationsmangel für die Verantwortlichkeit unerheblich. -/
theorem organisationsmangel_nur_bei_mitarbeitern (t : Tat) (h : istEntscheidungstraeger t.taeter = true)
    (b : Bool) : ergebnis { t with organisationsmangel := b } = ergebnis t := by
  simp [ergebnis, bezug, h]

/-- Befund (§ 3 Abs 3 Z 2): Bei der Tat eines Mitarbeiters ist der Organisationsmangel unverzichtbar. -/
theorem mitarbeitertat_braucht_organisationsmangel (t : Tat) (h : istMitarbeiter t.taeter = true)
    (hm : t.organisationsmangel = false) : verantwortlichFestgestellt t = false := by
  have : istEntscheidungstraeger t.taeter = false := by
    cases ht : t.taeter <;> simp_all [istEntscheidungstraeger, istMitarbeiter]
  cases hg : istVerband t.gebilde <;> cases hf : t.finanzvergehen <;> cases hb : bezug t <;>
    cases hm2 : mitarbeiterTatErfuellt t <;>
    simp [verantwortlichFestgestellt, ergebnis, this, h, hm, hg, hf, hb, hm2]

/-- Befund (§ 3 Abs 3 Z 1): Bei einem Vorsatzdelikt genügt ein bloß fahrlässig handelnder Mitarbeiter
    nicht. -/
theorem vorsatzdelikt_braucht_vorsatz_des_mitarbeiters (t : Tat) (h : istMitarbeiter t.taeter = true)
    (hv : t.vorsatzdelikt = true) (hm : t.mitarbeiterVorsatz = false) : verantwortlichFestgestellt t = false := by
  have : istEntscheidungstraeger t.taeter = false := by
    cases ht : t.taeter <;> simp_all [istEntscheidungstraeger, istMitarbeiter]
  cases hg : istVerband t.gebilde <;> cases hf : t.finanzvergehen <;> cases hb : bezug t <;>
    simp [verantwortlichFestgestellt, ergebnis, this, h, hv, hm, hg, hf, hb, mitarbeiterTatErfuellt]

/-! ## Nicht-Leerheit: jeder Ausgang kommt vor -/

/-- Ein Beispiel für jeden Konstruktor von `Ergebnis`. -/
theorem beispiele_ergebnis :
    ergebnis { gebilde := .einzelunternehmer, taeter := .vertretungsbefugt, zuGunsten := true }
      = .keinVerband ∧
    ergebnis { finanzvergehen := true, taeter := .vertretungsbefugt, zuGunsten := true }
      = .finanzvergehenNachFinStrG ∧
    ergebnis { taeter := .vertretungsbefugt } = .keinBezugZumVerband ∧
    ergebnis { taeter := .dritter, zuGunsten := true } = .taeterGehoertNichtDazu ∧
    ergebnis { taeter := .vertretungsbefugt, zuGunsten := true, schuldhaft := .nein }
      = .anknuepfungstatFehlt ∧
    ergebnis { taeter := .vertretungsbefugt, zuGunsten := true } = .schuldOffen ∧
    ergebnis { taeter := .arbeitsverhaeltnis, pflichtverletzung := true } = .anknuepfungstatFehlt ∧
    ergebnis { taeter := .arbeitsverhaeltnis, pflichtverletzung := true, mitarbeiterSorgfaltswidrig := true }
      = .organisationsmangelFehlt ∧
    ergebnis { taeter := .vertretungsbefugt, zuGunsten := true, schuldhaft := .ja } = .verantwortlichDurchEntscheidungstraeger ∧
    ergebnis { taeter := .ueberlassen, zuGunsten := true, mitarbeiterSorgfaltswidrig := true,
               organisationsmangel := true } = .verantwortlichDurchMitarbeiter := by
  decide

/-- **Beispiel (was bei offener Schuld feststeht, AP 177):** Ohne Bezug zum Verband, ohne Rechtswidrigkeit oder bei einem Täter, der
    nicht dazugehört, ist das Ergebnis schon bei offener Schuld festgelegt und bleibt bei jeder Entscheidung gleich
    (`ergebnis_schuld_offen_bleibt`); die Verantwortlichkeit ist dann in jedem Fall nicht festgestellt (`verantwortlichFestgestellt` ist `false`). Mit Bezug und Rechtswidrigkeit hängt sie
    an der Schuld: `ja` verantwortlich, `nein` Anknüpfungstat fehlt, `offen` schuldOffen. -/
theorem beispiele_schuld_offen :
    let t : Tat := { taeter := .vertretungsbefugt }
    ergebnis t = .keinBezugZumVerband ∧ ergebnis { t with schuldhaft := .ja } = .keinBezugZumVerband ∧
    ergebnis { t with schuldhaft := .nein } = .keinBezugZumVerband ∧
    ergebnis { t with zuGunsten := true, rechtswidrig := false } = .anknuepfungstatFehlt ∧
    ergebnis { t with zuGunsten := true, rechtswidrig := false, schuldhaft := .ja } = .anknuepfungstatFehlt ∧
    ergebnis { t with zuGunsten := true } = .schuldOffen ∧
    ergebnis { t with zuGunsten := true, schuldhaft := .ja } = .verantwortlichDurchEntscheidungstraeger ∧
    ergebnis { t with zuGunsten := true, schuldhaft := .nein } = .anknuepfungstatFehlt ∧
    verantwortlichFestgestellt { t with zuGunsten := true } = false := by
  decide

/-- `ergebnis_schuld_offen_bleibt` angewendet (Nicht-Leerheit der Annahmen: Schuld offen, Ergebnis nicht `schuldOffen`). -/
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

end AustrianLawLean.VbVG.Verantwortlichkeit
