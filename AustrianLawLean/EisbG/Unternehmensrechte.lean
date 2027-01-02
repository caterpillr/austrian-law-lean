import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EisbG.Genehmigung

/-!
# Rechte der Eisenbahn: Betrieb, Konkurrenzschutz, Duldung, Ersatzverkehr (§§ 18 bis 18d EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027. § 18 (`NOR40241081`), § 18a (`NOR40078935`), § 18b (`NOR40078936`), § 18c (`NOR40078937`), § 18d (`NOR40176426`).

* **Bauen und betreiben:** Das berechtigte Unternehmen darf die Bahn im Rahmen seiner Genehmigungen bauen, betreiben und erhalten und ist dafür ausschließlich zuständig. Wer nur Verkehrsdienste erbringt, darf die dafür nötigen Anlagen und Betriebsmittel bauen und betreiben, nicht die Bahn selbst (§ 18).
* **Konkurrenzschutz:** Während der Konzession darf niemandem eine Bahn gestattet werden, die ihm unzumutbar Konkurrenz machen würde (§ 18a).
* **Duldung:** Eigentümer neben der Bahn müssen Oberleitungen, Halterungen, Signale und ähnliche Einrichtungen ohne Entschädigung dulden, solange die Nutzung nicht erheblich beeinträchtigt wird (§ 18c).
* **Ersatzverkehr:** Bei vorübergehenden Störungen oder Einstellung aus Sicherheitsgründen darf das Verkehrsunternehmen Busse einsetzen (§ 18d).

Ob eine erhebliche Beeinträchtigung vorliegt, ist nach § 11 lit e vom Ministerium zu entscheiden, wenn es darauf ankommt (`EisbG/Bahnarten.lean`).

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur "EisenbahnG 1957 §…" --gericht Vwgh` und `--gericht Vfgh` sowie `ris.py judikatur "EisbG §…" --gericht Justiz` (der OGH führt das Gesetz als „EisbG“; unter „EisenbahnG 1957“ gibt es dort keine Treffer). Gelesen sind die Rechtssätze, nicht die Entscheidungstexte.
Treffer VwGH/VfGH/OGH: § 18 27/2/1, § 18a 0/0/0, § 18b 4/0/0, § 18c 3/0/0, § 18d 0/0/0.

* **VwGH Ra 2022/03/0044** (ECLI:AT:VWGH:2022:RA2022030044.L05): Das Duldungsrecht nach § 18c gilt »für Eingriffsmaßnahmen von geringerer Intensität«; bei erheblicher Beeinträchtigung braucht es eine Enteignung (L07). So rechnet `duldung`.
* Die Rechtssätze zu § 18 Abs 2 (Schutz vor Konkurrenz) und zum OGH 8 Ob 515/79 betreffen eine frühere Fassung; dieser Schutz steht nicht mehr im geltenden § 18.
* Die Rechtssätze zu § 18b (Baugenehmigung und Enteignung) sind Verfahrensrecht außerhalb dieser Funktionen.

## Annahmen

* § 18c erfasst nur das Errichten und Anbringen der Einrichtungen; ob die Bahn ein Grundstück für Bau- oder Erhaltungsarbeiten betreten darf, regeln diese Paragrafen nicht.

## Nicht modelliert

* @nicht-modelliert 10011302/p18/abs4: Recht, Hilfseinrichtungen selbst zu errichten und alle Arbeiten selbst vorzunehmen, eine Erlaubnis ohne Bedingungen.
* @nicht-modelliert 10011302/p18b: Enteignungsrecht nach Maßgabe des Eisenbahn-Enteignungsentschädigungsgesetzes; die Entschädigung regelt jenes Gesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 bis 18d EisbG: Betriebsrechte, Konkurrenzschutz, Duldungsrecht, Schienenersatzverkehr | `eisbg_duldung_nur_ohne_erhebliche_beeintraechtigung`, `eisbg_ersatzverkehr_nur_bei_stoerung`

namespace AustrianLawLean.EisbG.Unternehmensrechte

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Bau- und Betriebsrechte (§ 18) -/

/-- Wozu das Unternehmen berechtigt ist. -/
inductive Unternehmensrecht where
  /-- Bau und Betrieb einer Bahn (Abs 1). -/
  | bauUndBetrieb
  /-- Verkehrsdienste auf öffentlichen Bahnen (Abs 2). -/
  | oeffentlicheVerkehrsdienste
  /-- Verkehrsdienste auf nicht-öffentlichen Bahnen (Abs 3). -/
  | nichtOeffentlicheVerkehrsdienste
  deriving DecidableEq, Repr

/-- Eine Tätigkeit, für die § 18 ein Recht gibt oder nicht. -/
inductive Taetigkeit where
  /-- Die Bahn selbst samt Infrastruktur bauen, betreiben, instandhalten, erneuern, umrüsten (Abs 1). -/
  | bauenBetreibenInstandhalten
  /-- Anlagen, Betriebsmittel und Zugehör für die eigenen Verkehrsdienste bauen und betreiben (Abs 2 und 3). -/
  | anlagenFuerEigeneVerkehrsdienste
  /-- Schienenfahrzeuge zum jeweiligen Zweck des Rechts betreiben (Abs 1 bis 3). -/
  | schienenfahrzeugeBetreiben
  | verkehrsmanagement
  | verschub
  | oeffentlicherVerkehr
  | nichtOeffentlicherGueterverkehr
  | werksverkehr
  | beschraenktOeffentlicherVerkehr
  deriving DecidableEq, Repr

/-- § 18 Abs 1 bis 3: Deckt das Recht die Tätigkeit? Immer im Rahmen der nötigen Konzessionen, Genehmigungen und Bewilligungen (hier nicht geprüft). `nein` heißt: § 18 gibt dieses Recht nicht.
    * @key 10011302/p18/abs1/satz1
    * @key 10011302/p18/abs1/satz2
    * @key 10011302/p18/abs2
    * @key 10011302/p18/abs3 -/
def rechtDeckt (r : Unternehmensrecht) (t : Taetigkeit) : Bool :=
  match r, t with
  | .bauUndBetrieb, .bauenBetreibenInstandhalten => true
  | _, .schienenfahrzeugeBetreiben => true
  | .oeffentlicheVerkehrsdienste, .anlagenFuerEigeneVerkehrsdienste => true
  | .nichtOeffentlicheVerkehrsdienste, .anlagenFuerEigeneVerkehrsdienste => true
  | .bauUndBetrieb, .verkehrsmanagement => true
  | .bauUndBetrieb, .verschub => true
  | .oeffentlicheVerkehrsdienste, .oeffentlicherVerkehr => true
  | .oeffentlicheVerkehrsdienste, .nichtOeffentlicherGueterverkehr => true
  | .oeffentlicheVerkehrsdienste, .werksverkehr => true
  | .oeffentlicheVerkehrsdienste, .beschraenktOeffentlicherVerkehr => true
  | .nichtOeffentlicheVerkehrsdienste, .nichtOeffentlicherGueterverkehr => true
  | .nichtOeffentlicheVerkehrsdienste, .werksverkehr => true
  | .nichtOeffentlicheVerkehrsdienste, .beschraenktOeffentlicherVerkehr => true
  | _, _ => false

example :
    rechtDeckt .bauUndBetrieb .schienenfahrzeugeBetreiben = true ∧ rechtDeckt .oeffentlicheVerkehrsdienste .schienenfahrzeugeBetreiben = true ∧
    rechtDeckt .nichtOeffentlicheVerkehrsdienste .schienenfahrzeugeBetreiben = true ∧ rechtDeckt .oeffentlicheVerkehrsdienste .anlagenFuerEigeneVerkehrsdienste = true ∧
    rechtDeckt .nichtOeffentlicheVerkehrsdienste .anlagenFuerEigeneVerkehrsdienste = true ∧ rechtDeckt .bauUndBetrieb .anlagenFuerEigeneVerkehrsdienste = false ∧
    rechtDeckt .oeffentlicheVerkehrsdienste .bauenBetreibenInstandhalten = false ∧
    rechtDeckt .bauUndBetrieb .verschub = true ∧ rechtDeckt .bauUndBetrieb .verkehrsmanagement = true ∧ rechtDeckt .bauUndBetrieb .oeffentlicherVerkehr = false ∧
    rechtDeckt .oeffentlicheVerkehrsdienste .oeffentlicherVerkehr = true ∧ rechtDeckt .oeffentlicheVerkehrsdienste .werksverkehr = true ∧
    rechtDeckt .nichtOeffentlicheVerkehrsdienste .nichtOeffentlicherGueterverkehr = true ∧ rechtDeckt .nichtOeffentlicheVerkehrsdienste .oeffentlicherVerkehr = false ∧
    rechtDeckt .nichtOeffentlicheVerkehrsdienste .verschub = false ∧ rechtDeckt .nichtOeffentlicheVerkehrsdienste .beschraenktOeffentlicherVerkehr = true ∧
    rechtDeckt .bauUndBetrieb .bauenBetreibenInstandhalten = true ∧ rechtDeckt .oeffentlicheVerkehrsdienste .nichtOeffentlicherGueterverkehr = true ∧
    rechtDeckt .oeffentlicheVerkehrsdienste .beschraenktOeffentlicherVerkehr = true ∧ rechtDeckt .nichtOeffentlicheVerkehrsdienste .werksverkehr = true := by decide

/-! ## Konkurrenzschutz (§ 18a) -/

/-- § 18a: Während der Konzessionsdauer darf niemandem gestattet werden, eine andere Bahn zu errichten, die eine dem Konzessionsinhaber nicht zumutbare Konkurrenzierung bedeuten würde. `ja` heißt: die Gestattung ist verboten. Greift das Verbot nicht, ist damit noch nichts gestattet (`offen`).
    * @key 10011302/p18a -/
def gestattungVerboten (waehrendKonzession : Bool) (konkurrenzierungUnzumutbar : Wertung) : Wertung :=
  if und (.ofBool waehrendKonzession) konkurrenzierungUnzumutbar = .ja then .ja else .offen

example : gestattungVerboten true .ja = .ja ∧ gestattungVerboten false .ja = .offen ∧ gestattungVerboten true .nein = .offen ∧ gestattungVerboten true .offen = .offen := by decide

/-! ## Duldung (§ 18c) -/

/-- Was § 18c für den Eigentümer bedeutet. -/
inductive Duldung where
  /-- Dulden, ohne Enteignung und ohne Anspruch auf Entschädigung. -/
  | dulden
  /-- § 18c trägt den Anspruch nicht (erhebliche Beeinträchtigung). -/
  | nichtNach18c
  | offen
  deriving DecidableEq, Repr

/-- § 18c: Muss ein Eigentümer eine für den Betrieb erforderliche Einrichtung (Oberleitung, Halterung, Signal, Schaltkasten, Haltestellenzeichen und dergleichen) ohne Entschädigung dulden? `gesetzAnwendbar`: Das Gesetz gilt für die Bahn (nicht ausgenommen nach § 8 Abs 2). `erforderlich`: Die Einrichtung ist für Betrieb oder Verkehr erforderlich.
    * @key 10011302/p18c -/
def duldung (gesetzAnwendbar : Bool) (erforderlich : Wertung) (erheblicheBeeintraechtigung : Wertung) : Duldung :=
  if !gesetzAnwendbar then .nichtNach18c else
  match erforderlich, erheblicheBeeintraechtigung with
  | .ja, .nein => .dulden
  | .nein, _ => .nichtNach18c
  | _, .ja => .nichtNach18c
  | _, _ => .offen

/-- **Duldung ohne Entschädigung** nur, wenn die Einrichtung erforderlich ist und die Nutzung nicht erheblich beeinträchtigt wird. -/
theorem eisbg_duldung_nur_ohne_erhebliche_beeintraechtigung :
    duldung true .ja .nein = .dulden ∧ duldung true .ja .ja = .nichtNach18c ∧ duldung true .nein .nein = .nichtNach18c ∧ duldung true .offen .ja = .nichtNach18c ∧
    duldung true .ja .offen = .offen ∧ duldung true .offen .nein = .offen ∧ duldung true .offen .offen = .offen ∧ duldung false .ja .nein = .nichtNach18c := by decide

/-! ## Schienenersatzverkehr (§ 18d) -/

/-- Anlass des Ersatzverkehrs. -/
inductive Anlass where
  | voruebergehendeStoerung
  /-- Einstellung des Betriebes aus Sicherheitsgründen (§ 19b). -/
  | einstellungAusSicherheitsgruenden
  | anderes
  deriving DecidableEq, Repr

/-- § 18d: Darf das Unternehmen während des Zeitraums den Personen-, Gepäck- oder Güterverkehr mit nicht schienengebundenen Fahrzeugen durchführen? Nur bei öffentlicher Bahn und berechtigtem Unternehmen. § 18d verpflichtet dazu nicht und sagt über andere Rechtsgrundlagen nichts (`offen`).
    * @key 10011302/p18d -/
def ersatzverkehrErlaubt (oeffentlicheBahn berechtigt : Bool) (a : Anlass) : Wertung :=
  if oeffentlicheBahn && berechtigt && a != .anderes then .ja else .offen

/-- **Ersatzbusse** erlaubt § 18d nur bei öffentlichen Bahnen, bei vorübergehender Störung oder Sicherheitseinstellung. -/
theorem eisbg_ersatzverkehr_nur_bei_stoerung :
    ersatzverkehrErlaubt true true .voruebergehendeStoerung = .ja ∧ ersatzverkehrErlaubt true true .einstellungAusSicherheitsgruenden = .ja ∧
    ersatzverkehrErlaubt true true .anderes = .offen ∧ ersatzverkehrErlaubt false true .voruebergehendeStoerung = .offen ∧
    ersatzverkehrErlaubt true false .voruebergehendeStoerung = .offen := by decide

end AustrianLawLean.EisbG.Unternehmensrechte
