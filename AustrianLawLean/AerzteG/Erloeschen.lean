import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Erlöschen, Verzicht, Untersagung der Berufsausübung (§§ 59 bis 63, 65)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 59 (`NOR40279712`), § 60 (`NOR12142698`), § 61 (`NOR12142699`), § 62 (`NOR40279713`), § 63 (`NOR40106899`), § 65 (`NOR40071979`). § 64 ist aufgehoben. Die sechs Monate der Einstellung (§ 59 Abs 1 Z 3)
stehen in `AerzteG.Berufsberechtigung`.

Zitate:
* **§ 60 ÄrzteG** (Auszug): „Der Verzicht wird im Zeitpunkt des Einlangens der Meldung bei der Österreichischen
  Ärztekammer (§ 29 Abs. 1 Z 4) wirksam.“
* **§ 62 Abs 1 ÄrzteG** (Auszug): „die Ausübung des ärztlichen Berufs bis zum rechtskräftigen Abschluss des betreffenden
  Verfahrens gemäß Z 1 bis 3 zu untersagen, sofern es das öffentliche Wohl erfordert und Gefahr in Verzug ist.“
* **§ 62 Abs 2 ÄrzteG** (Auszug): „bei Gefahr im Verzug die Ausübung des ärztlichen Berufes bis zur Höchstdauer von sechs
  Wochen untersagen.“

## Rechtsprechung

* **VwGH Ra 2025/11/0048** (2025-05-27): Die Streichung wegen mangelnder Vertrauenswürdigkeit ist keine Strafe, sondern
  »eine administrative Maßnahme zum Schutz der Öffentlichkeit vor nicht vertrauenswürdigen Ärzten«.
* **VwGH Ra 2023/11/0058** (2024-06-13): Nach Streichung genügt der Ablauf der Untersagung nicht; für die Wiedereintragung
  sind die Voraussetzungen neuerlich zu prüfen.
* **VwGH Ra 2021/11/0145** (2024-04-09): Zeiten einer vorläufigen Untersagung nach § 62 zählen nicht zum
  Streichungstatbestand der Nichtausübung; die Untersagung hat präventiven Charakter.
* **VwGH Ra 2022/11/0118** (2022-08-26): Die vorläufige Untersagung wegen eines Strafverfahrens ist mit dessen
  rechtskräftigem Abschluss befristet.

## Spannungen

### Sechs Wochen nach § 62 Abs 2

**Art:** Wortlaut. **Wortlaut:** § 62 Abs 2 nennt eine „Höchstdauer von sechs Wochen“, nicht, ob der 42. Tag nach Beginn
noch dazu zählt. **Modell:** Bis zum 41. Tag nach Beginn ja, am 42. offen, danach nein.

## Annahmen

* „Länger als drei Monate“ (§ 59 Abs 3 Z 4): Die Untersagung dauert länger, wenn ihr letzter Tag den Tag erreicht, der
  drei Monate nach ihrem ersten liegt (wie bei § 59 Abs 1 Z 3).
* „Unverzüglich“ ist Wertung.

## Nicht modelliert

Das Disziplinarverfahren, die Erwachsenenvertretung und die Organisation der Ärztekammern.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p59/abs2/satz1: Wahrnehmung von Amts wegen`
* `@nicht-modelliert 10011138/p59/abs2/satz2: Mitwirkungspflicht im Verfahren, Begutachtungen`
* `@nicht-modelliert 10011138/p60/t1/satz3: Verständigung der Bezirksverwaltungsbehörde`
* `@nicht-modelliert 10011138/p62/abs3: Kenntnisgabe an Bezirksgericht und Staatsanwaltschaft`
* `@nicht-modelliert 10011138/p62/abs4/satz1: Mitteilungspflichten der Gerichte, Staatsanwaltschaften und Verwaltungsbehörden`
* `@nicht-modelliert 10011138/p62/abs4/z1-2: Gegenstände der Mitteilung`
* `@nicht-modelliert 10011138/p62/abs4/s1/satz1: Mitteilungspflichten der Gerichte`
* `@nicht-modelliert 10011138/p62/abs4/s1/satz2: Mitteilung der Staatsanwaltschaften`
* `@nicht-modelliert 10011138/p62/abs4/s1/satz3: Mitteilung der Verwaltungsbehörden`
* `@nicht-modelliert 10011138/p62/abs4/s1/satz4: Anzeige auch an die Dienststelle`
* `@nicht-modelliert 10011138/p62/abs4a: Datenübermittlung nach der StPO`
* `@nicht-modelliert 10011138/p62/abs4b/satz1: Mitwirkungspflicht bei Erwachsenenvertretung`
* `@nicht-modelliert 10011138/p62/abs4b/satz2: Übermittlung von Akten durch das Gericht`
* `@nicht-modelliert 10011138/p62/abs5/satz1: Anhörung der Ärztekammer und gegebenenfalls der Dienststelle vor der Untersagung`
* `@nicht-modelliert 10011138/p62/abs5/satz2: Mitteilung der Untersagung an die Ärztekammer`
* `@nicht-modelliert 10011138/p64/t1: aufgehoben`
* `@nicht-modelliert 10011138/p65/abs1/satz1: Einrichtung der Ärztekammern`
* `@nicht-modelliert 10011138/p65/abs1/satz2: Bezeichnung der Ärztekammern`
* `@nicht-modelliert 10011138/p65/abs2: Körperschaften öffentlichen Rechts`
* `@nicht-modelliert 10011138/p65/abs3/satz1: Rechtspersönlichkeit der Kurienversammlungen`
* `@nicht-modelliert 10011138/p65/abs3/satz2: Bezeichnung der Kurienversammlungen`
-/

-- Modultabelle: §§ 59 bis 65 ÄrzteG (Erlöschen, Streichung, Verzicht, Untersagung, Ausweis) | `aerzteg_streichung_mit_bescheid_ab_mehr_als_drei_monaten`, `aerzteg_untersagung_nur_bei_oeffentlichem_wohl_und_gefahr`, `aerzteg_sechs_wochen_hoechstens`

namespace AustrianLawLean.AerzteG.Erloeschen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Gründe des § 59 Abs 1. -/
inductive Grund where
  /-- Z 1: Wegfall einer Voraussetzung. -/
  | wegfall
  /-- Z 2: eine Voraussetzung hat ursprünglich nicht bestanden. -/
  | urspruenglichFehlend
  /-- Z 3: Einstellung länger als sechs Monate. -/
  | einstellung
  /-- Z 4: befristete Untersagung durch Disziplinarerkenntnis, mit Beginn und letztem Tag. -/
  | befristeteUntersagung (beginn letzterTag : Datum)
  /-- Z 5: Streichung durch Disziplinarerkenntnis. -/
  | streichung
  /-- Z 6: Verzicht. -/
  | verzicht
  deriving DecidableEq, Repr

/-- Was der Präsident der Ärztekammer nach § 59 Abs 3 tut. -/
inductive Verfahren where
  /-- Bescheid, dass die Berechtigung nicht besteht, und Streichung. -/
  | bescheidNichtBesteht
  /-- Bescheid, dass die Berechtigung nicht bestanden hat, und Streichung. -/
  | bescheidNichtBestanden
  /-- Streichung und Verständigung. -/
  | streichungUndVerstaendigung
  /-- Keine Streichung nach Abs 3 (Untersagung bis drei Monate). -/
  | keineStreichung
  deriving DecidableEq, Repr

/-- @key 10011138/p59/abs1/satz1, 10011138/p59/abs1/z1, 10011138/p59/abs1/z2, 10011138/p59/abs1/z4, 10011138/p59/abs1/z5, 10011138/p59/abs1/z6, 10011138/p59/abs3/satz1, 10011138/p59/abs3/z1-4
    § 59 Abs 1 und 3: Bei jedem dieser Gründe erlischt die Berechtigung; was der Präsident tut, richtet sich nach dem
    Grund. Bei der befristeten Untersagung wird nur bei mehr als drei Monaten gestrichen. -/
def verfahren : Grund → Verfahren
  | .wegfall | .streichung => .bescheidNichtBesteht
  | .urspruenglichFehlend => .bescheidNichtBestanden
  | .einstellung | .verzicht => .streichungUndVerstaendigung
  | .befristeteUntersagung b l =>
    if Datum.le (Datum.plusMonate b 3) l then .bescheidNichtBesteht else .keineStreichung

/-- @key 10011138/p59/abs2/satz3, 10011138/p59/abs2/satz4
    § 59 Abs 2: Der Präsident kann bei beeinträchtigter Eignung oder Vertrauenswürdigkeit Auflagen vorschreiben; werden
    sie ungerechtfertigt nicht erfüllt, fällt die Eignung oder Vertrauenswürdigkeit weg. -/
def eignungWeggefallenDurchAuflage (auflageVorgeschrieben erfuellt gerechtfertigtNichtErfuellt : Bool) : Wertung :=
  if auflageVorgeschrieben && !erfuellt && !gerechtfertigtNichtErfuellt then .ja else .offen

/-- @key 10011138/p59/abs4
    § 59 Abs 4: Bei Z 1 und 2 ist bei Dienstverhältnis zu Gebietskörperschaft oder öffentlich-rechtlicher Körperschaft
    auch die vorgesetzte Dienststelle zu hören. -/
def dienststelleZuHoeren (verfahrenZuZ1oderZ2 oeffentlichesDienstverhaeltnis : Bool) : Bool :=
  verfahrenZuZ1oderZ2 && oeffentlichesDienstverhaeltnis

/-- @key 10011138/p59/abs5
    § 59 Abs 5: Wer die Erfordernisse des § 4 neuerlich nachweisen kann, darf die Wiederaufnahme anmelden. -/
def wiederaufnahmeAnmeldbar (erfordernisseNachweisbar : Bool) : Wertung :=
  if erfordernisseNachweisbar then .ja else .nein

/-- @key 10011138/p59/abs6
    § 59 Abs 6: Mit der Berechtigung erlischt auch die Bewilligung zur Hausapotheke. -/
def hausapothekeErlischt (berechtigungErloschen : Bool) : Wertung := if berechtigungErloschen then .ja else .offen

/-- Wen die Ärztin nach Erlöschen noch behandeln darf (§ 59 Abs 7). -/
inductive Person where
  /-- Sie selbst. -/
  | selbst
  /-- Ehegatte, eingetragene Partnerin oder Lebensgefährte. -/
  | partner
  /-- Verwandte in auf- und absteigender Linie samt deren Partnern. -/
  | geradeLinie
  /-- Sonstige Familienmitglieder samt Partnern; `gemeinsamerHaushalt`. -/
  | sonstigeFamilie (gemeinsamerHaushalt : Bool)
  /-- Andere. -/
  | fremd
  deriving DecidableEq, Repr

/-- @key 10011138/p59/abs7
    § 59 Abs 7: In den Fällen Z 3 bis 6 bleibt die Behandlung von sich selbst und Angehörigen erlaubt; bei Z 1 und 2
    nicht aus dieser Bestimmung. -/
def darfNochBehandeln (g : Grund) (p : Person) : Bool :=
  match g with
  | .wegfall | .urspruenglichFehlend => false
  | _ =>
    match p with
    | .selbst | .partner | .geradeLinie => true
    | .sonstigeFamilie h => h
    | .fremd => false

/-- @key 10011138/p60/t1/satz1, 10011138/p60/t1/satz2
    § 60: Ein Verzicht ist möglich und wird mit dem Einlangen der Meldung bei der Ärztekammer wirksam. -/
def verzichtWirksam (einlangen heute : Datum) : Bool := Datum.le einlangen heute

/-- @key 10011138/p61/t1/satz1, 10011138/p61/t1/satz3
    § 61: Nach Ablauf der befristeten Untersagung lebt die Berechtigung wieder auf; Zeiten verbotener Ausübung und Zeiten
    ohne Möglichkeit der Ausübung zählen nicht mit. Neuer letzter Tag der Untersagung. -/
def letzterTagDerUntersagung (urspruenglich : Datum) (nichtAnzurechnendeTage : Nat) : Datum :=
  urspruenglich.plusTage nichtAnzurechnendeTage

/-- @key 10011138/p61/t1/satz2
    § 61: Vor der Wiederaufnahme ist der Ablauf der Ärztekammer nachzuweisen. Bei vorheriger Streichung braucht es zudem
    eine neue Eintragung (VwGH Ra 2023/11/0058). -/
def wiederaufnahmeErlaubt (ablaufNachgewiesen gestrichen neuEingetragen : Bool) : Bool :=
  ablaufNachgewiesen && (!gestrichen || neuEingetragen)

/-- @key 10011138/p62/abs1/satz1, 10011138/p62/abs1/z1-3, 10011138/p62/abs1/s1
    § 62 Abs 1: Der Landeshauptmann muss untersagen, wenn ein Verfahren (Erwachsenenvertretung oder Strafverfahren wegen
    grober Verfehlungen) eingeleitet ist, es das öffentliche Wohl erfordert und Gefahr in Verzug ist. -/
def untersagungZwingend (verfahrenEingeleitet oeffentlichesWohl gefahrInVerzug : Bool) : Bool :=
  verfahrenEingeleitet && oeffentlichesWohl && gefahrInVerzug

/-- @key 10011138/p62/abs2
    § 62 Abs 2: Bei psychischer Krankheit oder Suchtmittelmissbrauch mit Unfähigkeit und Gefahr im Verzug kann der
    Landeshauptmann bis sechs Wochen untersagen; ohne diese Voraussetzungen hilft die Stelle nicht. -/
def untersagungMoeglich (unfaehigWegenKrankheitOderSucht gefahrImVerzug : Bool) : Wertung :=
  if unfaehigWegenKrankheitOderSucht && gefahrImVerzug then .offen else .nein

/-- @key 10011138/p62/abs2
    § 62 Abs 2: Wirkt die Untersagung an diesem Tag noch (Höchstdauer sechs Wochen ab Beginn)? -/
def untersagungNochInHoechstdauer (beginn tag : Datum) : Wertung :=
  if Datum.lt tag beginn then .nein
  else if Datum.le tag (beginn.plusTage 41) then .ja
  else if tag = beginn.plusTage 42 then .offen
  else .nein

/-- @key 10011138/p62/abs5/satz3
    § 62 Abs 5: Gegen eine Untersagung nach Abs 2 hat die Ärztekammer das Recht der Beschwerde. -/
def kammerBeschwerdeRecht (nachAbs2 : Bool) : Wertung := if nachAbs2 then .ja else .offen

/-- @key 10011138/p63/t1/satz1, 10011138/p63/t1/satz2
    § 63: Wer die Berechtigung durch Erlöschen oder Untersagung verliert, liefert unverzüglich die Bescheinigung und den
    Ärzteausweis ab; bei ursprünglichem Mangel den Ausweis. -/
def ausweisAbzuliefern (erloschenOderUntersagt urspruenglicherMangelGestrichen : Bool) : Wertung :=
  if erloschenOderUntersagt || urspruenglicherMangelGestrichen then .ja else .offen

/-- @key 10011138/p63/t1/satz3
    § 63: Wird nicht abgeliefert, zieht die Bezirksverwaltungsbehörde auf Antrag der Ärztekammer den Ausweis
    zwangsweise ein. -/
def zwangsweiseEinzuziehen (nichtAbgeliefert antragDerKammer : Bool) : Bool := nichtAbgeliefert && antragDerKammer

/-! ## Befunde -/

/-- Bei befristeter Untersagung nur ab mehr als drei Monaten Bescheid und Streichung. -/
theorem aerzteg_streichung_mit_bescheid_ab_mehr_als_drei_monaten :
    verfahren (.befristeteUntersagung ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩) = .keineStreichung ∧
    verfahren (.befristeteUntersagung ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩) = .bescheidNichtBesteht ∧
    verfahren .wegfall = .bescheidNichtBesteht ∧ verfahren .urspruenglichFehlend = .bescheidNichtBestanden ∧
    verfahren .einstellung = .streichungUndVerstaendigung ∧ verfahren .verzicht = .streichungUndVerstaendigung ∧
    verfahren .streichung = .bescheidNichtBesteht := by
  decide +kernel

/-- Die vorläufige Untersagung nach Abs 1 braucht Verfahren, öffentliches Wohl und Gefahr in Verzug. -/
theorem aerzteg_untersagung_nur_bei_oeffentlichem_wohl_und_gefahr :
    untersagungZwingend true true true = true ∧ untersagungZwingend true false true = false ∧
    untersagungZwingend true true false = false ∧ untersagungZwingend false true true = false := by
  decide

/-- Sechs Wochen ab 2. März 2027: bis 12. April, der 13. April ist offen. -/
theorem aerzteg_sechs_wochen_hoechstens :
    untersagungNochInHoechstdauer ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .nein ∧
    untersagungNochInHoechstdauer ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = .ja ∧
    untersagungNochInHoechstdauer ⟨2027, 3, 2⟩ ⟨2027, 4, 12⟩ = .ja ∧
    untersagungNochInHoechstdauer ⟨2027, 3, 2⟩ ⟨2027, 4, 13⟩ = .offen ∧
    untersagungNochInHoechstdauer ⟨2027, 3, 2⟩ ⟨2027, 4, 14⟩ = .nein := by
  decide +kernel

example :
    eignungWeggefallenDurchAuflage true false false = .ja ∧ eignungWeggefallenDurchAuflage true true false = .offen ∧
    eignungWeggefallenDurchAuflage true false true = .offen ∧ eignungWeggefallenDurchAuflage false false false = .offen ∧
    dienststelleZuHoeren true true = true ∧ dienststelleZuHoeren true false = false ∧
    dienststelleZuHoeren false true = false ∧ wiederaufnahmeAnmeldbar true = .ja ∧ wiederaufnahmeAnmeldbar false = .nein ∧
    hausapothekeErlischt true = .ja ∧ hausapothekeErlischt false = .offen ∧
    darfNochBehandeln .verzicht .selbst = true ∧ darfNochBehandeln .verzicht .partner = true ∧
    darfNochBehandeln .einstellung .geradeLinie = true ∧ darfNochBehandeln .verzicht (.sonstigeFamilie true) = true ∧
    darfNochBehandeln .verzicht (.sonstigeFamilie false) = false ∧ darfNochBehandeln .verzicht .fremd = false ∧
    darfNochBehandeln .wegfall .selbst = false ∧ darfNochBehandeln .urspruenglichFehlend .partner = false ∧
    wiederaufnahmeErlaubt true false false = true ∧ wiederaufnahmeErlaubt true true false = false ∧
    wiederaufnahmeErlaubt true true true = true ∧ wiederaufnahmeErlaubt false false false = false ∧
    untersagungMoeglich true true = .offen ∧ untersagungMoeglich true false = .nein ∧
    untersagungMoeglich false true = .nein ∧ kammerBeschwerdeRecht true = .ja ∧ kammerBeschwerdeRecht false = .offen ∧
    ausweisAbzuliefern true false = .ja ∧ ausweisAbzuliefern false true = .ja ∧ ausweisAbzuliefern false false = .offen ∧
    zwangsweiseEinzuziehen true true = true ∧ zwangsweiseEinzuziehen true false = false ∧
    zwangsweiseEinzuziehen false true = false ∧
    letzterTagDerUntersagung ⟨2027, 3, 2⟩ 10 = ⟨2027, 3, 12⟩ ∧
    verzichtWirksam ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = true ∧ verzichtWirksam ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = false := by
  decide +kernel

end AustrianLawLean.AerzteG.Erloeschen
