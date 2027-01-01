import AustrianLawLean.AMG.Zulassung

/-!
# Nach der Zulassung: Einstellung, Aufhebung, Änderung, Rechtsübergang, Abverkauf (§§ 21, 23 bis 25a AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 21 (`NOR40256814`), § 23 (`NOR40256864`), § 24 (`NOR40256817`), § 24a (`NOR40256818`), § 24b (`NOR40256819`), § 25 (`NOR40153267`), § 25a (`NOR40259206`). Ergänzend gelesen ist die Fassung des § 25a am 31. Dezember 2023; die heutige gilt ab 1. Jänner 2024.

* **Einstellung:** Die Meldung hat „sofern nicht besondere Umstände vorliegen, spätestens vier Monate vor der Einstellung des Inverkehrbringens zu erfolgen“ (§ 21 Abs 2).
* **Aufhebung und Ruhen:** § 23 zählt je Art der Zulassung oder Registrierung eigene Gründe auf.
* **Änderungen:** Name, Zusammensetzung, Abgabe, Anwendungsgebiete und Dosierung brauchen eine Genehmigung; Abpackung mit Berührung und bestimmte Texte eine Zustimmung; der Rest wird gemeldet (§ 24).
* **Abverkauf:** Alte Packungen dürfen „bis zum jeweiligen Verfalldatum der Arzneispezialität in Verkehr gebracht werden, es sei denn, dies ist aus Gründen der Arzneimittelsicherheit nicht vertretbar“ (§ 25a Abs 1).

## Rechtsprechung

Nur die Rechtssätze gelesen (RIS, 1. Jänner 2027, Justiz und VwGH, `AMG §N` und `AMG 1983 §N`).

* **VwGH 2009/10/0136, 13. 5. 2011:** Für die Aufhebung zählen ursprüngliche und nachträgliche Versagungsgründe; maßgeblich ist die Sachlage bei Bescheiderlassung. Ein Antragsverfahren darf Anlass sein, die Aufhebung von Amts wegen zu prüfen. Die Gründe gehen als `versagungsgrundBekannt` ein.
* **VwGH 99/10/0054, 3. 9. 2001:** »bekannt werden« knüpft an den Zeitpunkt der Zulassung an, nicht an einen späteren Änderungsbescheid.

## Spannungen

### § 23 Abs 3 Z 1 nennt Versagungsgründe des § 10c Abs 3

* **Art:** Wortlaut.
* **Wortlaut:** Die Genehmigung für den Parallelimport ist aufzuheben, wenn „ein Versagungsgrund gemäß § 10c Abs. 3 vorlag“. § 10c Abs 3 zählt auf, was der Antrag zu enthalten hat; die Gründe für die Ablehnung stehen in § 19 Abs 2.
* **Rechtsprechung:** keine gefunden.
* **Modell:** Gemeint sind die Gründe des § 19 Abs 2 (Lesart, sonst hätte der Satz keinen Gegenstand).

### § 23 Abs 7 nennt für homöopathische „Z 1 und 2“

* **Art:** Wortlaut.
* **Wortlaut:** „Wenn ein Aufhebungsgrund gemäß Abs. 4 Z 1 und 2, Abs. 5 Z 1 oder 2 oder Abs. 6 Z 1 oder 2 vorliegt …“.
* **Rechtsprechung:** keine gefunden.
* **Modell:** „ein Aufhebungsgrund“: Einer genügt auch dort (Lesart).

## Annahmen

* **Vier Monate (§ 21 Abs 2):** Rückwärtsfrist vom Tag der Einstellung; fällt ihr letzter Tag auf einen freien Tag, ist eine Meldung bis zum nächsten Werktag `offen`.
* **Sechs Monate (§ 24 Abs 4):** Wann die Frist beginnt, sagt der Satz nicht; das Modell zählt ab dem Einlangen des Antrags (Lesart). Schweigen zählt nur, wenn die Unterlagen vollständig sind.
* **Jahresfristen:** Die Sperre des § 24 Abs 9 ist keine Frist für eine Handlung und wird nicht verschoben; die Umsetzungsfrist des § 25a Abs 2 ist eine Frist für eine Handlung (freies Ende: `offen` bis zum nächsten Werktag).
* **Nationale Zulassungen nach § 7:** Änderungen richten sich nach der Verordnung (EG) Nr. 1234/2008; ob daneben § 24 Abs 2 und 3 gelten, entscheidet das Modell nicht (`offen`).

## Nicht modelliert

* @nicht-modelliert p21/abs1: Meldung des Tags des ersten Inverkehrbringens; Pflicht ohne Frist.
* @nicht-modelliert p21/abs2/satz3: Inhalt der Meldung (Gründe).
* @nicht-modelliert p21/abs4/satz1: Veröffentlichung durch das Bundesamt.
* @nicht-modelliert p21/abs4/satz2: Erstreckung der Veröffentlichung auf Arzneimittel nach § 34 AMBO.
* @nicht-modelliert p24/abs6: Beilagen zu Antrag und Meldung.
* @nicht-modelliert p24/abs7/satz2: Beilagen zur Meldung.
* @nicht-modelliert p24b/abs1/satz1: Pflicht, eine vollständige Dokumentation bereitzuhalten; ohne Dauer und Bedingung.
* @nicht-modelliert p24b/abs1/satz2: Sinngemäße Geltung für den Parallelimporteur.
* @nicht-modelliert p24b/abs2/satz1: Auskunft zu Umsatz und Verschreibung auf Aufforderung.
* @nicht-modelliert p24b/abs2/satz2: Auskunft zum Absatz auf Aufforderung.
* @nicht-modelliert p24b/abs2/satz3: aufgehoben (Anmerkung).
* @nicht-modelliert p24/abs3/z2/s1: aufgehobene lit i (Anmerkung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 23 bis 25a AMG: Einstellungsmeldung, Aufhebung und Ruhen, Änderungen, Rechtsübergang, Abverkauf | `amg_parallelimport_kein_ruhen`, `amg_alte_packung_bis_verfall`

namespace AustrianLawLean.AMG.Bestand

open AustrianLawLean.AVG.Fristen (Tag Kalender verschiebe maxVerschiebung kalender2026)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AMG.Zulassung (monateVor)
open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## § 21: Einstellung des Inverkehrbringens -/

/-- § 21 Abs 2 und 3: Ist die Meldung der beabsichtigten Einstellung rechtzeitig? `besondereUmstaende`: dann greift die Viermonatsfrist nicht, und ein späterer Zeitpunkt ist `offen`. `nurAusfuhr`: Zulassung für Zwecke des § 9a Abs 5, Abs 1 und 2 gelten nicht. Die Pflicht trifft Inhaber einer Zulassung oder einer Registrierung traditioneller pflanzlicher oder apothekeneigener Arzneispezialitäten; homöopathische Registrierungen und Genehmigungen für den Parallelimport nennt § 21 nicht.
    * @key p21/abs2/satz1
    * @key p21/abs2/satz2
    * @key p21/abs3 -/
def einstellungMeldungRechtzeitig (k : Kalender) (gemeldet einstellung : Datum) (besondereUmstaende : Wertung) (nurAusfuhr : Bool) : Wertung :=
  if nurAusfuhr then .ja
  else if Datum.le gemeldet (monateVor einstellung 4) then .ja
  else if gemeldet.toTag ≤ verschiebe k maxVerschiebung (monateVor einstellung 4).toTag then .offen
  else if besondereUmstaende == .nein then .nein
  else .offen

/-- § 21 Abs 2 Satz 4: Muss auch die Agentur informiert werden? Wenn die Einstellung aus den Gründen der Art 116 oder 117 Abs 1 der Richtlinie 2001/83/EG erfolgt.
    * @key p21/abs2/satz4 -/
def agenturInformieren (ausGruendenDerRichtlinie : Bool) : Wertung := ofBool ausGruendenDerRichtlinie

/-! ## § 23: Aufhebung und Ruhen -/

/-- Was aufgehoben werden kann. -/
inductive Titel where
  | zulassung
  | parallelimport
  | homoeopathisch
  | apothekeneigen
  | traditionellPflanzlich
  deriving DecidableEq, Repr

/-- Sachverhalt für § 23. -/
structure Aufhebungsfall where
  /-- Z 1 erster Teil: ein Versagungs- oder Ablehnungsgrund lag bei der Entscheidung vor oder ist eingetreten (beim Parallelimport nach § 19 Abs 2, siehe Spannung). -/
  versagungsgrundBekannt : Wertung
  /-- Z 1 zweiter Teil: nachträgliche Auflagen reichen zum Gesundheitsschutz nicht aus (nicht bei Parallelimport). -/
  auflagenReichenNicht : Wertung
  /-- Z 2: in Verkehr gebracht ohne Erfüllung der Auflagen. -/
  auflagenVerletzt : Wertung
  /-- Z 2 zweiter Teil: Aufhebung zum Schutz der Gesundheit geboten (nicht bei Parallelimport). -/
  aufhebungGeboten : Wertung
  /-- Z 3: Verzicht des Inhabers. -/
  verzicht : Bool

/-- § 23 Abs 1, 4, 5 und 6, je Z 1 und 2: Liegt ein Aufhebungsgrund vor, der nicht im Verzicht besteht? Beim Parallelimport (Abs 3) genügen Versagungsgrund oder verletzte Auflage allein. -/
def aufhebungsgrund (t : Titel) (f : Aufhebungsfall) : Wertung :=
  if t = .parallelimport then oder f.versagungsgrundBekannt f.auflagenVerletzt
  else oder (und f.versagungsgrundBekannt f.auflagenReichenNicht) (und f.auflagenVerletzt f.aufhebungGeboten)

/-- § 23 Abs 1, 3 bis 6: Muss aufgehoben werden? Kann der Grund möglicherweise in angemessener Zeit beseitigt werden, darf das Bundesamt statt dessen das Ruhen verfügen (Abs 2 und 7), das Ergebnis ist dann `offen`; nicht beim Parallelimport und nicht beim Verzicht.
    * @key p23/abs1/satz1
    * @key p23/abs1/z1-3
    * @key p23/abs3/satz1
    * @key p23/abs3/z1-3
    * @key p23/abs4/satz1
    * @key p23/abs4/z1-3
    * @key p23/abs5/satz1
    * @key p23/abs5/z1-3
    * @key p23/abs6/satz1
    * @key p23/abs6/z1-3 -/
def aufheben (t : Titel) (f : Aufhebungsfall) (beseitigbarInAngemessenerZeit : Wertung) : Wertung :=
  if f.verzicht then .ja
  else if t = .parallelimport || beseitigbarInAngemessenerZeit == .nein then aufhebungsgrund t f
  else if aufhebungsgrund t f == .nein then .nein else .offen

/-- § 23 Abs 2 und 7: Kann statt dessen das Ruhen verfügt werden? Nur, wenn ein Grund der Z 1 oder 2 vorliegt und möglicherweise in angemessener Zeit beseitigt werden kann; ‚kann‘ bleibt `offen`. Für den Parallelimport sieht § 23 kein Ruhen vor.
    * @key p23/abs2
    * @key p23/abs7 -/
def ruhenMoeglich (t : Titel) (f : Aufhebungsfall) (beseitigbarInAngemessenerZeit : Wertung) : Wertung :=
  if t = .parallelimport || und (aufhebungsgrund t f) beseitigbarInAngemessenerZeit == .nein then .nein else .offen

/-! ## § 24: Änderungen -/

/-- Welche Änderung vorgenommen wird. -/
inductive Aenderung where
  /-- Abs 2 Z 1 bis 3 und 5: Name, Zusammensetzung, Abgabe im Kleinen, Dosierung und Art der Anwendung. -/
  | nameZusammensetzungAbgabeDosierung
  /-- Abs 2 Z 4: Anwendungsgebiete. `einschraenkung`: nur Einschränkung. -/
  | anwendungsgebiete (einschraenkung : Bool)
  /-- Abs 3 Z 1: Abpackung, die mit dem Mittel voll anliegend in dauernder Berührung steht. -/
  | abpackungMitBeruehrung
  /-- Abs 3 Z 2: Kennzeichnung, Gebrauchsinformation oder Fachinformation zu Gegenanzeigen, Warnhinweisen, Wechselwirkungen, Fertilität, Verkehrstüchtigkeit, Nebenwirkungen, Überdosierung oder Gewöhnung. -/
  | textSicherheit (nurVerbesserteSicherheit : Bool)
  /-- Jede andere Änderung. -/
  | andere
  deriving DecidableEq, Repr

/-- Was die Änderung braucht. -/
inductive Erfordernis where
  | genehmigung
  | zustimmung
  | meldung
  /-- Das Modell entscheidet nicht (nationale Zulassung: Verordnung (EG) Nr. 1234/2008). -/
  | offen
  deriving DecidableEq, Repr

/-- § 24 Abs 2, 3 und 5: Erfordernis für Änderungen an einer registrierten apothekeneigenen oder traditionellen pflanzlichen Arzneispezialität (`.apothekeneigen`, `.traditionellPflanzlich`). Für zugelassene ist das Ergebnis `offen`; für homöopathische gilt Abs 7 (`homoeopathischeAenderung`).
    * @key p24/abs2/satz1
    * @key p24/abs2/z1-5
    * @key p24/abs2/s1
    * @key p24/abs3/satz1
    * @key p24/abs3/z1
    * @key p24/abs3/z2/satz1
    * @key p24/abs3/z2/lita
    * @key p24/abs3/z2/litb
    * @key p24/abs3/z2/litc
    * @key p24/abs3/z2/litd
    * @key p24/abs3/z2/lite
    * @key p24/abs3/z2/litf
    * @key p24/abs3/z2/litg
    * @key p24/abs3/z2/lith
    * @key p24/abs3/s1
    * @key p24/abs5 -/
def aenderungErfordert (t : Titel) (a : Aenderung) : Erfordernis :=
  match t with
  | .zulassung | .parallelimport | .homoeopathisch => .offen
  | .apothekeneigen | .traditionellPflanzlich =>
    match a with
    | .nameZusammensetzungAbgabeDosierung => .genehmigung
    | .anwendungsgebiete einschraenkung => if einschraenkung then .meldung else .genehmigung
    | .abpackungMitBeruehrung => .zustimmung
    | .textSicherheit nurVerbessert => if nurVerbessert then .meldung else .zustimmung
    | .andere => .meldung

/-- § 24 Abs 4: Gilt die Zustimmung nach Abs 3 als erteilt? `widerspruchAm`: Tag des Widerspruchs, falls einer kam; `vollstaendig`: die Unterlagen sind feststehend vollständig.
    * @key p24/abs4 -/
def zustimmungFingiert (k : Kalender) (einlangen heute : Datum) (widerspruchAm : Option Datum) (vollstaendig : Bool) : Wertung :=
  let roh := (Datum.plusMonate einlangen 6).toTag
  let spaet := verschiebe k maxVerschiebung roh
  match widerspruchAm with
  | some w => if w.toTag ≤ roh then .nein else if w.toTag ≤ spaet then .offen else if vollstaendig then .ja else .offen
  | none => if heute.toTag ≤ spaet then .nein else if vollstaendig then .ja else .offen

/-- § 24 Abs 1: Ist die Änderung maßgebender Daten unverzüglich mitzuteilen? Für Bewilligungen nach § 7a und Registrierungen nach § 11a oder § 12.
    * @key p24/abs1 -/
def datenaenderungMitteilen (bewilligtOderRegistriert datenMassgebend : Bool) : Bool := bewilligtOderRegistriert && datenMassgebend

/-- Ergebnis für § 24 Abs 7. -/
inductive Homoeopathisch where
  | meldung
  | neuregistrierung
  deriving DecidableEq, Repr

/-- § 24 Abs 7 Satz 1 und 3: Änderungen homöopathischer Arzneispezialitäten sind zu melden, außer Änderungen der therapeutisch relevanten Zusammensetzung oder des Namens, die nicht auf Grund des Standes der Wissenschaft erforderlich sind; die brauchen eine Neuregistrierung.
    * @key p24/abs7/satz1
    * @key p24/abs7/satz3 -/
def homoeopathischeAenderung (zusammensetzungOderName wissenschaftlichErforderlich : Bool) : Homoeopathisch :=
  if zusammensetzungOderName && !wissenschaftlichErforderlich then .neuregistrierung else .meldung

/-- § 24 Abs 8 Satz 2: Braucht die Änderung der Rezeptpflicht eine Genehmigung? Nicht, wenn sie eine Rezeptfreistellung durch Außerkrafttreten der Rezeptpflichtstellung ist.
    * @key p24/abs8/satz2 -/
def rezeptaenderungGenehmigung (rezeptpflichtGeaendert freistellungDurchAusserkrafttreten : Bool) : Bool := rezeptpflichtGeaendert && !freistellungDurchAusserkrafttreten

/-- § 24 Abs 8 Satz 1: Sind für den Rezeptpflichtstatus maßgebende Daten unverzüglich mitzuteilen?
    * @key p24/abs8/satz1 -/
def rezeptdatenMitteilen (massgebendeDatenGeaendert : Bool) : Wertung := ofBool massgebendeDatenGeaendert

/-- § 24 Abs 9: Steht die Jahressperre einer Rezeptfreistellung für einen anderen Zulassungsinhaber mit demselben Wirkstoff entgegen? `aufDiesenDaten`: Die Freistellung soll sich auf die Daten der ersten stützen; auf eigene Daten gestützt sperrt Abs 9 nicht. `bescheid`: Rechtskraft der Freistellung, die auf signifikanten Versuchen beruht. Der Jahrestag zählt noch zur Sperre.
    * @key p24/abs9 -/
def freistellungGesperrt (signifikanteVersuche aufDiesenDaten gleicherWirkstoff andererInhaber : Bool) (bescheid heute : Datum) : Bool :=
  signifikanteVersuche && aufDiesenDaten && gleicherWirkstoff && andererInhaber && Datum.le bescheid heute && Datum.le heute (Datum.plusJahre bescheid 1)

/-! ## § 24a: Versagung und Auflagen -/

/-- § 24a Abs 1: Muss die Zulassung der Änderung versagt werden? Bei einem Grund des § 19 Abs 1 oder einer Änderung des grundsätzlichen Wesens.
    * @key p24a/abs1/satz1
    * @key p24a/abs1/z1
    * @key p24a/abs1/z2
    * @key p24a/abs1/s1 -/
def aenderungVersagen (versagungsgrundP19 grundsaetzlichesWesen : Wertung) : Wertung := oder versagungsgrundP19 grundsaetzlichesWesen

/-- § 24a Abs 2: Auflagen bei Zulassung der Änderung: nur, soweit erforderlich, dann zwingend.
    * @key p24a/abs2 -/
def aenderungAuflagen (versagt erforderlich : Wertung) : Wertung := und versagt.nicht erforderlich

/-! ## § 25: Rechtsübergang -/

/-- Wie die Rechte übergehen. -/
inductive Uebergang where
  | unterLebenden
  | erbweg
  deriving DecidableEq, Repr

/-- § 25: Gilt der Erwerber als Inhaber? Er muss nach § 9 antragsberechtigt sein, und die Erklärungen und Mitteilungen müssen beim Bundesamt eingelangt sein; unter Lebenden auch der Verzicht des bisherigen Inhabers.
    * @key p25/t1/satz1
    * @key p25/z1
    * @key p25/z2
    * @key p25/s1/satz1
    * @key p25/s1/satz2
    * @key p25/s1/satz3 -/
def erwerberIstInhaber (u : Uebergang) (berechtigtNach9 verzicht uebernahmeErklaerung mitteilungen : Bool) : Bool :=
  berechtigtNach9 && uebernahmeErklaerung && mitteilungen && (verzicht || u = .erbweg)

/-! ## § 25a: Abverkauf -/

/-- Wer die alte Packung in Verkehr bringen darf und bis wann, bei Änderungen nach der Verordnung (EG) Nr. 1234/2008 oder §§ 24, 25. `nein` heißt: nach § 25a nicht mehr (nach dem Verfalldatum). Vor dem 1. Jänner 2024 galt eine andere Fassung (`offen`). `vertretbar`: die Übergangsfrist ist aus Gründen der Arzneimittelsicherheit vertretbar.
    * @key p25a/abs1 -/
def alteVersionInVerkehr (heute verfall : Datum) (vertretbar : Wertung) : Wertung :=
  if Datum.lt heute ⟨2024, 1, 1⟩ then .offen
  else if Datum.lt verfall heute then .nein
  else vertretbar

/-- § 25a Abs 2: Hat der Inhaber einer Genehmigung für den Parallelimport die Änderung rechtzeitig umgesetzt? Ein Jahr nach behördlicher Genehmigung oder Meldung.
    * @key p25a/abs2 -/
def parallelimportUmgesetzt (k : Kalender) (genehmigtOderGemeldet umgesetzt : Datum) : Wertung :=
  if Datum.lt genehmigtOderGemeldet ⟨2024, 1, 1⟩ then .offen
  else if Datum.le umgesetzt (Datum.plusJahre genehmigtOderGemeldet 1) then .ja
  else if umgesetzt.toTag ≤ verschiebe k maxVerschiebung (Datum.plusJahre genehmigtOderGemeldet 1).toTag then .offen
  else .nein

/-! ## Sätze -/

/-- Muster für § 23: alle Merkmale offen gelassen bedeutet, nichts liegt vor. -/
def nichtsVor : Aufhebungsfall := ⟨.nein, .nein, .nein, .nein, false⟩

/-- **Parallelimport ohne Ruhen:** Dort genügt ein Versagungsgrund oder eine verletzte Auflage zur Aufhebung, und ein Ruhen sieht das Gesetz nicht vor. -/
theorem amg_parallelimport_kein_ruhen :
    aufheben .parallelimport { nichtsVor with versagungsgrundBekannt := .ja } .ja = .ja ∧ aufheben .parallelimport { nichtsVor with auflagenVerletzt := .ja } .nein = .ja ∧
    aufheben .zulassung { nichtsVor with versagungsgrundBekannt := .ja } .nein = .nein ∧
    ruhenMoeglich .parallelimport { nichtsVor with versagungsgrundBekannt := .ja, auflagenReichenNicht := .ja } .ja = .nein ∧
    ruhenMoeglich .zulassung { nichtsVor with versagungsgrundBekannt := .ja, auflagenReichenNicht := .ja } .ja = .offen ∧
    ruhenMoeglich .zulassung { nichtsVor with auflagenVerletzt := .ja, aufhebungGeboten := .ja } .ja = .offen ∧
    ruhenMoeglich .zulassung { nichtsVor with versagungsgrundBekannt := .ja, auflagenReichenNicht := .ja } .nein = .nein ∧
    ruhenMoeglich .zulassung nichtsVor .ja = .nein := by
  decide

/-- **Alte Packungen:** Bis zum Verfalldatum dürfen sie verkauft werden, danach nicht mehr; vor 2024 rechnet das Modell nicht. -/
theorem amg_alte_packung_bis_verfall :
    alteVersionInVerkehr ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ .ja = .ja ∧ alteVersionInVerkehr ⟨2027, 4, 1⟩ ⟨2027, 3, 31⟩ .ja = .nein ∧
    alteVersionInVerkehr ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ .nein = .nein ∧ alteVersionInVerkehr ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ .offen = .offen ∧
    alteVersionInVerkehr ⟨2023, 12, 31⟩ ⟨2028, 1, 1⟩ .ja = .offen ∧ alteVersionInVerkehr ⟨2024, 1, 1⟩ ⟨2028, 1, 1⟩ .ja = .ja := by
  decide

/-- Parallelimport: Jahresfrist, freies Ende (6. März 2027 ist ein Samstag), Stichtag. -/
theorem amg_parallelimport_umsetzung :
    parallelimportUmgesetzt kalender2026 ⟨2026, 3, 6⟩ ⟨2027, 3, 6⟩ = .ja ∧ parallelimportUmgesetzt kalender2026 ⟨2026, 3, 6⟩ ⟨2027, 3, 7⟩ = .offen ∧
    parallelimportUmgesetzt kalender2026 ⟨2026, 3, 6⟩ ⟨2027, 3, 8⟩ = .offen ∧ parallelimportUmgesetzt kalender2026 ⟨2026, 3, 6⟩ ⟨2027, 3, 9⟩ = .nein ∧
    parallelimportUmgesetzt kalender2026 ⟨2023, 12, 31⟩ ⟨2024, 1, 1⟩ = .offen ∧ parallelimportUmgesetzt kalender2026 ⟨2024, 1, 1⟩ ⟨2024, 1, 1⟩ = .ja := by
  decide

/-- Einstellungsmeldung: vier Monate vor dem 6. Juli 2027 ist Samstag, der 6. März 2027. -/
theorem amg_einstellungsmeldung_beispiele :
    einstellungMeldungRechtzeitig kalender2026 ⟨2027, 3, 6⟩ ⟨2027, 7, 6⟩ .nein false = .ja ∧
    einstellungMeldungRechtzeitig kalender2026 ⟨2027, 3, 7⟩ ⟨2027, 7, 6⟩ .nein false = .offen ∧
    einstellungMeldungRechtzeitig kalender2026 ⟨2027, 3, 8⟩ ⟨2027, 7, 6⟩ .nein false = .offen ∧
    einstellungMeldungRechtzeitig kalender2026 ⟨2027, 3, 9⟩ ⟨2027, 7, 6⟩ .nein false = .nein ∧
    einstellungMeldungRechtzeitig kalender2026 ⟨2027, 3, 9⟩ ⟨2027, 7, 6⟩ .ja false = .offen ∧
    einstellungMeldungRechtzeitig kalender2026 ⟨2027, 7, 5⟩ ⟨2027, 7, 6⟩ .nein true = .ja ∧
    agenturInformieren true = .ja ∧ agenturInformieren false = .nein := by
  decide

/-- Änderungen, Zustimmung durch Schweigen (6. März 2027 plus sechs Monate ist Montag, der 6. September), Rezeptstatus und Rechtsübergang. -/
theorem amg_aenderung_beispiele :
    aenderungErfordert .apothekeneigen .nameZusammensetzungAbgabeDosierung = .genehmigung ∧ aenderungErfordert .traditionellPflanzlich (.anwendungsgebiete false) = .genehmigung ∧
    aenderungErfordert .apothekeneigen (.anwendungsgebiete true) = .meldung ∧ aenderungErfordert .apothekeneigen .abpackungMitBeruehrung = .zustimmung ∧
    aenderungErfordert .apothekeneigen (.textSicherheit false) = .zustimmung ∧ aenderungErfordert .apothekeneigen (.textSicherheit true) = .meldung ∧
    aenderungErfordert .apothekeneigen .andere = .meldung ∧ aenderungErfordert .zulassung .andere = .offen ∧ aenderungErfordert .homoeopathisch .andere = .offen ∧
    aenderungErfordert .parallelimport .andere = .offen ∧
    homoeopathischeAenderung true false = .neuregistrierung ∧ homoeopathischeAenderung true true = .meldung ∧ homoeopathischeAenderung false false = .meldung ∧
    datenaenderungMitteilen true true = true ∧ datenaenderungMitteilen false true = false ∧ datenaenderungMitteilen true false = false ∧
    rezeptaenderungGenehmigung true false = true ∧ rezeptaenderungGenehmigung true true = false ∧ rezeptaenderungGenehmigung false false = false ∧ rezeptdatenMitteilen true = .ja ∧ rezeptdatenMitteilen false = .nein ∧
    aenderungVersagen .nein .nein = .nein ∧ aenderungVersagen .ja .nein = .ja ∧ aenderungVersagen .nein .ja = .ja ∧
    aenderungAuflagen .nein .ja = .ja ∧ aenderungAuflagen .ja .ja = .nein ∧ aenderungAuflagen .nein .nein = .nein ∧
    erwerberIstInhaber .unterLebenden true true true true = true ∧ erwerberIstInhaber .unterLebenden true false true true = false ∧
    erwerberIstInhaber .erbweg true false true true = true ∧ erwerberIstInhaber .erbweg false false true true = false ∧
    erwerberIstInhaber .erbweg true false false true = false ∧ erwerberIstInhaber .erbweg true false true false = false := by
  decide

/-- Zustimmung durch Schweigen und Jahressperre. -/
theorem amg_zustimmung_durch_schweigen :
    zustimmungFingiert kalender2026 ⟨2027, 3, 6⟩ ⟨2027, 9, 6⟩ none true = .nein ∧ zustimmungFingiert kalender2026 ⟨2027, 3, 6⟩ ⟨2027, 9, 7⟩ none true = .ja ∧
    zustimmungFingiert kalender2026 ⟨2027, 3, 6⟩ ⟨2027, 9, 7⟩ none false = .offen ∧ zustimmungFingiert kalender2026 ⟨2027, 3, 6⟩ ⟨2027, 9, 7⟩ (some ⟨2027, 9, 6⟩) true = .nein ∧
    zustimmungFingiert kalender2026 ⟨2027, 3, 6⟩ ⟨2027, 9, 8⟩ (some ⟨2027, 9, 7⟩) true = .ja ∧ zustimmungFingiert kalender2026 ⟨2027, 3, 6⟩ ⟨2027, 9, 8⟩ (some ⟨2027, 9, 7⟩) false = .offen ∧
    freistellungGesperrt true true true true ⟨2026, 3, 6⟩ ⟨2027, 3, 6⟩ = true ∧ freistellungGesperrt true true true true ⟨2026, 3, 6⟩ ⟨2027, 3, 7⟩ = false ∧
    freistellungGesperrt true true true true ⟨2026, 3, 6⟩ ⟨2026, 3, 5⟩ = false ∧ freistellungGesperrt false true true true ⟨2026, 3, 6⟩ ⟨2026, 6, 6⟩ = false ∧
    freistellungGesperrt true true false true ⟨2026, 3, 6⟩ ⟨2026, 6, 6⟩ = false ∧ freistellungGesperrt true true true false ⟨2026, 3, 6⟩ ⟨2026, 6, 6⟩ = false := by
  decide

/-- **Grenzfälle:** Eine verletzte Auflage allein hebt nicht auf, ein Versagungsgrund allein auch nicht (Ausnahme Parallelimport); ein Widerspruch am verschobenen letzten Tag und die Jahressperre am Tag der Rechtskraft. -/
theorem amg_bestand_grenzfaelle :
    aufheben .zulassung nichtsVor .nein = .nein ∧ aufheben .zulassung nichtsVor .ja = .nein ∧ aufheben .parallelimport nichtsVor .nein = .nein ∧
    aufheben .zulassung { nichtsVor with auflagenVerletzt := .ja } .nein = .nein ∧
    aufheben .zulassung { nichtsVor with versagungsgrundBekannt := .ja, auflagenReichenNicht := .ja } .nein = .ja ∧
    aufheben .zulassung { nichtsVor with auflagenVerletzt := .ja, aufhebungGeboten := .ja } .nein = .ja ∧
    aufheben .zulassung { nichtsVor with auflagenVerletzt := .ja, aufhebungGeboten := .ja } .ja = .offen ∧
    aufheben .homoeopathisch { nichtsVor with auflagenVerletzt := .ja, aufhebungGeboten := .ja } .offen = .offen ∧
    aufheben .zulassung { nichtsVor with verzicht := true } .ja = .ja ∧
    ruhenMoeglich .zulassung { nichtsVor with versagungsgrundBekannt := .ja } .ja = .nein ∧
    ruhenMoeglich .zulassung { nichtsVor with auflagenReichenNicht := .ja } .ja = .nein ∧
    ruhenMoeglich .zulassung { nichtsVor with auflagenVerletzt := .ja } .ja = .nein ∧
    ruhenMoeglich .zulassung { nichtsVor with aufhebungGeboten := .ja } .ja = .nein ∧
    zustimmungFingiert kalender2026 ⟨2027, 3, 5⟩ ⟨2027, 9, 8⟩ (some ⟨2027, 9, 6⟩) true = .offen ∧
    freistellungGesperrt true true true true ⟨2026, 3, 6⟩ ⟨2026, 3, 6⟩ = true ∧ freistellungGesperrt true false true true ⟨2026, 3, 6⟩ ⟨2026, 6, 6⟩ = false := by
  decide +kernel

end AustrianLawLean.AMG.Bestand
