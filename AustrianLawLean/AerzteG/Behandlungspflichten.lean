import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Ärztegesetz 1998: Behandlungspflichten, Qualität, e-card, Sterbende, Rücktritt (§§ 49 bis 50)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 49 (`NOR40279709`, in Kraft seit 30. Juli 2026), § 49a (`NOR40211904`), § 50 (`NOR12142688`). Die Übertragung an Gesundheitsberufe, die
Studierenden (§ 49 Abs 3 bis 5) und die Meldefrist stehen in `AerzteG.Berufspflichten`.

Zitate:
* **§ 49 Abs 2a ÄrzteG** (Auszug): „Ärzte und Gruppenpraxen haben regelmäßig eine umfassende Evaluierung der Qualität
  durchzuführen“.
* **§ 49a Abs 2 ÄrzteG** (Auszug): „Im Sinne des Abs. 1 ist es bei Sterbenden insbesondere auch zulässig, im Rahmen
  palliativmedizinischer Indikationen Maßnahmen zu setzen, deren Nutzen zur Linderung schwerster Schmerzen und Qualen im
  Verhältnis zum Risiko einer Beschleunigung des Verlusts vitaler Lebensfunktionen überwiegt.“
* **§ 50 Abs 1 ÄrzteG** (Auszug): „Beabsichtigt ein Arzt von einer Behandlung zurückzutreten, so hat er seinen Rücktritt
  dem Kranken oder den für dessen Pflege verantwortlichen Personen, erforderlichenfalls auch der Aufenthaltsgemeinde des
  Kranken, wegen Vorsorge für anderweitigen ärztlichen Beistand, rechtzeitig anzuzeigen.“

## Rechtsprechung

* **OGH RS0133608** (2Ob49/21a, 2Ob57/23f): »Der Patient hat aus dem Behandlungsvertrag ein Recht auf Behandlung nach den
  anerkannten Methoden der medizinischen Wissenschaft.« Nicht modelliert (Vertragsrecht).
* VwGH zu § 49 („ÄrzteG 1998 §49“): 40 Rechtssätze, die zehn neuesten angesehen; sie betreffen die Sorgfalts- und
  Fortbildungspflicht des Abs 1, die hier nicht gerechnet ist. Zu § 50 nichts verzeichnet.

## Annahmen

* „Rechtzeitig“, „gewissenhaft“ und die Abwägung nach § 49a Abs 2 sind Wertungen.
* § 49 Abs 7 Schlussteil nimmt aus, was durch einen Widerspruch nach §§ 15, 16 GTelG 2012 „ausgeschlossen ist“. Speichern
  und Erheben der erfassten ELGA-Daten fallen dann weg; ob der Widerspruch auch die Verwendung der e-card und den
  Impfeintrag ausschließt, steht im GTelG 2012 (nicht modelliert) und ist offen.
* Die fünf Jahre der Glaubhaftmachung werden ab dem Ende des letzten nachgewiesenen Zeitraums gezählt.

## Nicht modelliert

Das Fortbildungsprogramm, die Qualitätsstandards, die technischen Voraussetzungen der e-card-Anbindung und die
Vergütung.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p49/abs1/satz1: Pflicht zur gewissenhaften Betreuung; Maßstab ist die ärztliche Wissenschaft`
* `@nicht-modelliert 10011138/p49/abs1/satz2: Fortbildungs- und Sorgfaltspflicht dem Grunde nach`
* `@nicht-modelliert 10011138/p49/abs2c/satz3: Überprüfung der Meldungen durch die Ärztekammer`
* `@nicht-modelliert 10011138/p49/abs2c/satz4: Tochtergesellschaft der Ärztekammer`
* `@nicht-modelliert 10011138/p49/abs3/satz2: Verantwortung für die Anordnung; die Haftung richtet sich nach ABGB`
-/

-- Modultabelle: §§ 49 bis 50 ÄrzteG (persönliche Ausübung, Evaluierung, e-card, Sterbebeistand, Rücktritt) | `aerzteg_hilfsperson_nur_unter_anordnung_und_aufsicht`, `aerzteg_ruecktritt_mit_anzeige`, `aerzteg_palliativ_bei_uebergewicht_zulaessig`

namespace AustrianLawLean.AerzteG.Behandlungspflichten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Persönlich und unmittelbar (§ 49 Abs 2) -/

/-- Wer eine Leistung erbringt. -/
inductive Ausfuehrung where
  /-- Die Ärztin selbst, auch durch Telemedizin. -/
  | selbst (telemedizin : Bool)
  /-- Eine Hilfsperson; `genaueAnordnung`, `staendigeAufsicht`. -/
  | hilfsperson (genaueAnordnung staendigeAufsicht : Bool)
  deriving DecidableEq, Repr

/-- @key 10011138/p49/abs2/satz1, 10011138/p49/abs2/satz2
    § 49 Abs 2: Persönlich und unmittelbar, auch telemedizinisch; Hilfspersonen nur nach genauen Anordnungen und unter
    ständiger Aufsicht. Die Übertragung an Gesundheitsberufe (Abs 3) ist hier nicht gemeint. -/
def ausfuehrungZulaessig : Ausfuehrung → Bool
  | .selbst _ => true
  | .hilfsperson a s => a && s

/-! ## Qualität und Fortbildung (§ 49 Abs 2a bis 2c) -/

/-- @key 10011138/p49/abs2a
    § 49 Abs 2a: Ärzte und Gruppenpraxen evaluieren regelmäßig die Qualität und übermitteln die Ergebnisse. -/
def evaluierungPflicht (arztOderGruppenpraxis : Bool) : Wertung :=
  if arztOderGruppenpraxis then .ja else .offen

/-- @key 10011138/p49/abs2b
    § 49 Abs 2b: Unmittelbare Gesundheitsgefährdung oder eine von der Ärztin zu vertretende Unterlassung der Evaluierung sind
    schwerwiegende Berufspflichtverletzungen; ein Kündigungsgrund nach § 343 Abs 4 ASVG nur, wenn die Prozess- oder
    Strukturqualitätsstandards betroffen sind. -/
def kassenKuendigungsgrund (unmittelbareGefahr unterbliebenZuVertreten prozessOderStrukturBetroffen : Bool) : Bool :=
  (unmittelbareGefahr || unterbliebenZuVertreten) && prozessOderStrukturBetroffen

/-- @key 10011138/p49/abs2c/satz1
    § 49 Abs 2c Satz 1: Selbständig Berechtigte machen die Fortbildung zumindest alle fünf Jahre glaubhaft. Letzter Tag,
    an dem die nächste Glaubhaftmachung noch im Rhythmus liegt. -/
def naechsteGlaubhaftmachungBis (ende : Datum) (selbstaendig : Bool) : Option Datum :=
  if selbstaendig then some (Datum.plusJahre ende 5) else none

/-! ## e-card, ELGA, eImpfpass (§ 49 Abs 7 und 8) -/

/-- Die Lage einer freiberuflich Tätigen oder ihrer Angestellten. -/
inductive EcardLage where
  /-- Gutachterliche Aufträge. -/
  | gutachten
  /-- Arbeitsmedizin (§ 81 ASchG). -/
  | arbeitsmedizin
  /-- Wohnsitzärztin; `vertretungInOrdination`: sie vertritt in einer Ordination. -/
  | wohnsitz (vertretungInOrdination : Bool)
  /-- Sonst freiberuflich oder bei Freiberuflichen angestellt. -/
  | freiberuflichOderDortAngestellt
  /-- Nicht freiberuflich (etwa im Krankenhaus angestellt). -/
  | andere
  deriving DecidableEq, Repr

/-- Die Vorgaben des § 49 Abs 7 Z 1 bis 3. -/
inductive Vorgabe where
  /-- Z 1: e-card, ELGA und eImpfpass verwenden. -/
  | verwenden
  /-- Z 2: ELGA-Gesundheitsdaten speichern. -/
  | speichern
  /-- Z 3: ELGA-Gesundheitsdaten erheben, soweit für die Berufspflichten notwendig. -/
  | erheben
  deriving DecidableEq, Repr

/-- @key 10011138/p49/abs7/satz1, 10011138/p49/abs7/z1, 10011138/p49/abs7/z2, 10011138/p49/abs7/z3, 10011138/p49/abs8/satz1, 10011138/p49/abs8/z1-3
    § 49 Abs 7 und 8: Müssen e-card, ELGA und eImpfpass verwendet (Z 1), ELGA-Daten gespeichert (Z 2) und erhoben (Z 3)
    werden? Ausgenommen sind Gutachter, Arbeitsmediziner und Wohnsitzärzte außer bei Vertretung in Ordinationen.
    Vor 2026 offen (Verwendungspflicht spätestens mit 1. Jänner 2026). `widerspruch`: Ein Widerspruch der Patientin
    erfasst diese Daten; dann wird nicht gespeichert und erhoben, zur Verwendung offen. Nur soweit technisch mit
    verhältnismäßigem Aufwand möglich. -/
def elgaPflicht (heute : Datum) (v : Vorgabe) (widerspruch : Bool) (l : EcardLage) : Wertung :=
  let erfasst : Wertung := match l with
    | .andere => .offen
    | .gutachten | .arbeitsmedizin => .nein
    | .wohnsitz vertretung => Wertung.ofBool vertretung
    | .freiberuflichOderDortAngestellt => .ja
  if erfasst != .ja then erfasst
  else if Datum.lt heute ⟨2026, 1, 1⟩ then .offen
  else if !widerspruch then .ja
  else match v with
    | .verwenden => .offen
    | .speichern | .erheben => .nein

/-- @key 10011138/p49/abs7/z4, 10011138/p49/abs7/s1/satz1
    § 49 Abs 7 Z 4 und Satz 1 des Schlussteils: Impfangaben sind im eImpfpass zu speichern. Wird ein Widerspruchsrecht
    ausgeübt, ist offen, ob es den Impfeintrag ausschließt (GTelG 2012). Die Ausnahmen des Abs 8 betreffen Z 4 nicht. -/
def impfeintragPflicht (freiberuflichOderDortAngestellt widerspruchAusgeuebt : Bool) : Wertung :=
  if freiberuflichOderDortAngestellt && !widerspruchAusgeuebt then .ja else .offen

/-- @key 10011138/p49/abs7/s1/satz2
    § 49 Abs 7: Wird eine Vorgabe nicht angewendet, ist die Patientin vor der Leistung zu informieren. -/
def informationVorLeistungNoetig (nichtAnwendung : Bool) : Wertung :=
  if nichtAnwendung then .ja else .offen

/-- @key 10011138/p49/abs4/satz2
    § 49 Abs 4 Satz 2: Turnusärzte dürfen die ausbildenden Ärzte bei Studierenden vertreten, wenn die
    Abteilungsleitung die Kenntnisse schriftlich bestätigt. -/
def turnusVertretungZulaessig (schriftlichBestaetigt : Bool) : Wertung :=
  Wertung.ofBool schriftlichBestaetigt

/-- @key 10011138/p49/abs6
    § 49 Abs 6: Für Personen mit anhängigem Nostrifizierungsverfahren der Humanmedizin gelten Abs 4 und 5 sinngemäß. -/
def wieStudierendeBehandelt (studentOderNostrifikation : Bool) : Wertung :=
  if studentOderNostrifikation then .ja else .offen

/-- @key 10011138/p49/abs3/satz3
    § 49 Abs 3 Satz 3: Bei übertragenen Tätigkeiten entfällt die ärztliche Aufsicht, wenn die Regelungen des
    Gesundheitsberufs keine vorsehen; ohne Übertragung sagt die Stelle nichts (offen). Die Übertragung selbst steht in
    `AerzteG.Berufspflichten.uebertragung`. -/
def aufsichtEntfaellt (uebertragenAnGesundheitsberuf berufsregelVerlangtAufsicht : Bool) : Wertung :=
  if uebertragenAnGesundheitsberuf then Wertung.ofBool (!berufsregelVerlangtAufsicht) else .offen

/-! ## Sterbende (§ 49a) und Rücktritt (§ 50) -/

/-- @key 10011138/p49a/abs1, 10011138/p49a/abs2
    § 49a: Beistand den Sterbenden; palliativmedizinisch indizierte Maßnahmen sind zulässig, wenn ihr Nutzen zur Linderung
    schwerster Schmerzen das Risiko der Beschleunigung überwiegt (Wertung). Andere Fälle regelt die Stelle nicht. -/
def palliativMassnahme (sterbend palliativIndiziert : Bool) (nutzenUeberwiegt : Wertung) : Wertung :=
  if sterbend && palliativIndiziert && nutzenUeberwiegt == .ja then .ja else .offen

/-- @key 10011138/p50/abs1
    § 50 Abs 1: Wer zurücktreten will, zeigt das rechtzeitig (Wertung) an: der Kranken oder den für die Pflege
    Verantwortlichen, notfalls auch der Aufenthaltsgemeinde. -/
def ruecktrittOrdnungsgemaess (angezeigtAnKrankeOderPflege : Bool) (gemeindeErforderlich angezeigtAnGemeinde : Bool)
    (rechtzeitig : Wertung) : Wertung :=
  (Wertung.ofBool (angezeigtAnKrankeOderPflege && (!gemeindeErforderlich || angezeigtAnGemeinde))).und rechtzeitig

/-- @key 10011138/p50/abs2
    § 50 Abs 2: Werden in einem dringenden Fall gleichzeitig mehrere gerufen, entscheidet die Kranke nicht und gibt es kein
    Einvernehmen, übernimmt die zuerst Eingetroffene. Sonst sagt die Stelle nichts. -/
def uebernimmtBehandlung (dringendMehrereGerufen krankeEntscheidet einvernehmen zuerstEingetroffen : Bool) : Wertung :=
  if dringendMehrereGerufen && !krankeEntscheidet && !einvernehmen then Wertung.ofBool zuerstEingetroffen else .offen

/-- @key 10011138/p50/abs3
    § 50 Abs 3: In den Fällen des Abs 2 kann eine Vergütung auch verlangen, wer zur Behandlung bereit war, ohne dass eine
    stattfand. -/
def verguetungOhneBehandlung (dringendMehrereGerufen bereit : Bool) : Wertung :=
  if dringendMehrereGerufen && bereit then .ja else .offen

/-! ## Befunde -/

/-- Hilfspersonen nur unter genauer Anordnung und ständiger Aufsicht; Telemedizin ist persönliche Ausübung. -/
theorem aerzteg_hilfsperson_nur_unter_anordnung_und_aufsicht :
    ausfuehrungZulaessig (.selbst true) = true ∧ ausfuehrungZulaessig (.selbst false) = true ∧
    ausfuehrungZulaessig (.hilfsperson true true) = true ∧ ausfuehrungZulaessig (.hilfsperson true false) = false ∧
    ausfuehrungZulaessig (.hilfsperson false true) = false := by
  decide

/-- Rücktritt nur mit rechtzeitiger Anzeige. -/
theorem aerzteg_ruecktritt_mit_anzeige :
    ruecktrittOrdnungsgemaess true false false .ja = .ja ∧ ruecktrittOrdnungsgemaess false false false .ja = .nein ∧
    ruecktrittOrdnungsgemaess true true false .ja = .nein ∧ ruecktrittOrdnungsgemaess true true true .ja = .ja ∧
    ruecktrittOrdnungsgemaess true false false .nein = .nein ∧
    ruecktrittOrdnungsgemaess true false false .offen = .offen := by
  decide

/-- Palliativmaßnahmen: zulässig bei überwiegendem Nutzen, sonst entscheidet diese Stelle nicht. -/
theorem aerzteg_palliativ_bei_uebergewicht_zulaessig :
    palliativMassnahme true true .ja = .ja ∧ palliativMassnahme true true .nein = .offen ∧
    palliativMassnahme true true .offen = .offen ∧ palliativMassnahme false true .ja = .offen ∧
    palliativMassnahme true false .ja = .offen := by
  decide

example :
    evaluierungPflicht true = .ja ∧ evaluierungPflicht false = .offen ∧
    kassenKuendigungsgrund true false true = true ∧ kassenKuendigungsgrund false true true = true ∧
    kassenKuendigungsgrund true true false = false ∧ kassenKuendigungsgrund false false true = false ∧
    naechsteGlaubhaftmachungBis ⟨2027, 3, 2⟩ true = some ⟨2032, 3, 2⟩ ∧
    naechsteGlaubhaftmachungBis ⟨2027, 3, 2⟩ false = none ∧
    elgaPflicht ⟨2027, 1, 1⟩ .verwenden false .freiberuflichOderDortAngestellt = .ja ∧
    elgaPflicht ⟨2026, 1, 1⟩ .verwenden false .freiberuflichOderDortAngestellt = .ja ∧
    elgaPflicht ⟨2025, 12, 31⟩ .verwenden false .freiberuflichOderDortAngestellt = .offen ∧
    elgaPflicht ⟨2027, 1, 1⟩ .verwenden false .gutachten = .nein ∧ elgaPflicht ⟨2027, 1, 1⟩ .verwenden false .arbeitsmedizin = .nein ∧
    elgaPflicht ⟨2027, 1, 1⟩ .verwenden false (.wohnsitz false) = .nein ∧ elgaPflicht ⟨2027, 1, 1⟩ .verwenden false (.wohnsitz true) = .ja ∧
    elgaPflicht ⟨2025, 12, 31⟩ .verwenden false (.wohnsitz true) = .offen ∧ elgaPflicht ⟨2027, 1, 1⟩ .verwenden false .andere = .offen ∧
    impfeintragPflicht true false = .ja ∧ impfeintragPflicht true true = .offen ∧ impfeintragPflicht false false = .offen ∧
    informationVorLeistungNoetig true = .ja ∧ informationVorLeistungNoetig false = .offen ∧
    turnusVertretungZulaessig true = .ja ∧ turnusVertretungZulaessig false = .nein ∧
    wieStudierendeBehandelt true = .ja ∧ wieStudierendeBehandelt false = .offen ∧
    aufsichtEntfaellt true false = .ja ∧ aufsichtEntfaellt true true = .nein ∧
    aufsichtEntfaellt false false = .offen ∧
    uebernimmtBehandlung true false false true = .ja ∧ uebernimmtBehandlung true false false false = .nein ∧
    uebernimmtBehandlung true true false true = .offen ∧ uebernimmtBehandlung false false false true = .offen ∧
    uebernimmtBehandlung true false true true = .offen ∧
    verguetungOhneBehandlung true true = .ja ∧ verguetungOhneBehandlung true false = .offen ∧
    verguetungOhneBehandlung false true = .offen := by
  decide +kernel

/-- Die ELGA-Pflicht des Wohnsitzarztes gilt ab dem 1. Jänner 2026. -/
example :
    elgaPflicht ⟨2025, 12, 31⟩ .verwenden false (.wohnsitz true) = .offen ∧ elgaPflicht ⟨2026, 1, 1⟩ .verwenden false (.wohnsitz true) = .ja := by
  decide +kernel

/-- Ein Widerspruch der Patientin nimmt das Speichern und Erheben aus; die Ausnahmen nach Abs 8 bleiben. -/
theorem aerzteg_elga_widerspruch_schliesst_speichern_aus :
    elgaPflicht ⟨2027, 1, 1⟩ .speichern false .freiberuflichOderDortAngestellt = .ja ∧
    elgaPflicht ⟨2027, 1, 1⟩ .speichern true .freiberuflichOderDortAngestellt = .nein ∧
    elgaPflicht ⟨2027, 1, 1⟩ .erheben true .freiberuflichOderDortAngestellt = .nein ∧
    elgaPflicht ⟨2027, 1, 1⟩ .verwenden true .freiberuflichOderDortAngestellt = .offen ∧
    elgaPflicht ⟨2027, 1, 1⟩ .speichern true (.wohnsitz false) = .nein ∧
    elgaPflicht ⟨2027, 1, 1⟩ .speichern true .andere = .offen := by
  decide +kernel

end AustrianLawLean.AerzteG.Behandlungspflichten
