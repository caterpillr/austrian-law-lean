import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Entscheidung über Anträge: Auflagen, Ablehnung, Verfahren im EWR (§§ 18 bis 19b AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 18 (`NOR40256809`), § 18a (`NOR40256810`), § 18b (`NOR40148012`), § 19 (`NOR40256811`), § 19a (`NOR40143519`), § 19b (`NOR40256812`). Die Entscheidungsfrist und ihre Hemmung (§ 18 Abs 1 und 2) rechnet `AMG.Zulassung`.

* **Auflagen:** Die Zulassung „ist unter Vorschreibung von Bedingungen oder Auflagen zu erteilen, wenn diese zum Schutz der Gesundheit, für die Arzneimittelsicherheit oder eine wirksame Seuchenbekämpfung erforderlich sind“ (§ 18 Abs 3).
* **Ablehnung:** § 19 Abs 1 zählt sechzehn Gründe auf. „Abweichend von Abs. 1 ist ein Antrag auf Zulassung nicht abzuweisen, wenn der Antragsteller nachweisen kann, dass er aus objektiv nachvollziehbaren, im Anhang I der Richtlinie 2001/83/EG genannten Gründen keine vollständigen Daten über Sicherheit oder Wirksamkeit bei bestimmungsgemäßem Gebrauch vorlegen kann.“ (§ 19 Abs 3).
* **Nachträglich:** Auflagen können auch später vorgeschrieben werden, nach Anhörung des Inhabers (§ 19a Abs 1).

## Rechtsprechung

Nur die Rechtssätze gelesen (RIS, 1. Jänner 2027, Justiz und VwGH, `AMG §N` und `AMG 1983 §N`).

* **VwGH 2002/10/0096, 21. 11. 2005** (zu § 22 Abs 1 in der damaligen Fassung, heute § 19): »Da die Versagungsgründe des § 22 Abs. 1 AMG alternativ genannt sind, ist bereits bei Vorliegen eines einzigen Versagungsgrundes dem Antrag … nicht stattzugeben.« Entspricht der Oder-Verknüpfung in `ablehnen`.
* **VwGH 99/10/0054, 3. 9. 2001** (zu § 22 Abs 1 Z 3 alt): für das Urteil der Bedenklichkeit genügt ein nach dem Stand der Wissenschaft begründeter Verdacht, ein naturwissenschaftlicher Kausalitätsnachweis ist nicht nötig. Das Modell nimmt die Schädlichkeit als `Wertung` entgegen.
* **OGH 4 Ob 202/03i, 21. 10. 2003** (RS0118236): »§19a und §94a AMG betreffen die laufende Kontrolle bereits zugelassener oder als zugelassen geltender Arzneimittel.«

## Spannungen

### § 19 Abs 1 Z 14 nennt eine Verordnung nach § 48

* **Art:** Wortlaut.
* **Wortlaut:** „… nicht entsprechend dem jeweiligen Stand der Wissenschaften oder einer gemäß § 48 erlassenen Verordnung durchgeführt wurden“. § 48 heißt heute ‚Sanktionen‘ und enthält keine Verordnungsermächtigung; Regeln zu nichtklinischen Prüfungen verlangt § 48b Abs 2.
* **Rechtsprechung:** keine gefunden.
* **Modell:** Der Grund ist eine Eingabe; welche Verordnung gemeint ist, entscheidet das Modell nicht.

### § 19 Abs 1 Z 16 und § 18a Abs 1

* **Art:** Wortlaut.
* **Wortlaut:** Nach § 19 Abs 1 Z 16 ist der Antrag abzulehnen, wenn sich ein gleich lautender Antrag „auf eine bereits in einer anderen Vertragspartei … zugelassene Arzneispezialität bezieht“; nach § 18a Abs 1 hat das Bundesamt in diesem Fall „das in Titel III Kapitel 4 … angeführte Verfahren anzuwenden“.
* **Rechtsprechung:** keine gefunden.
* **Modell:** Wird der Antrag im Verfahren nach § 18a geführt, trägt Z 16 die Ablehnung nicht sicher (`offen`); außerhalb führt Z 16 zur Ablehnung.

## Annahmen

* **Abs 3 und die Gründe:** Der Nachweis nimmt fehlende Daten über Sicherheit oder Wirksamkeit und den fehlenden Wirksamkeitsnachweis (Z 8) weg. Ob er auch Zweifel an der Unbedenklichkeit (Z 3 und 4) oder ungeeignete klinische Daten (Z 15) überwindet, ist `offen`. Alle übrigen Gründe bleiben, auch andere Lücken im Antrag (Lesart).
* **§ 19 Abs 2:** Die Gründe des Abs 1 gelten für den Parallelimport sinngemäß; das Modell nimmt sie als eine Eingabe.

## Nicht modelliert

* @nicht-modelliert p18/abs3/satz2: Einleitung der Beispiele für Auflagen.
* @nicht-modelliert p18/abs3/z1-6: Beispiele möglicher Auflagen („insbesondere“); keine abschließende Liste.
* @nicht-modelliert p18a/abs3: Wie Abs 1 für die Registrierung homöopathischer Arzneispezialitäten, Verfahren nach der Richtlinie 2001/83/EG.
* @nicht-modelliert p18a/abs4: Wie Abs 2 für die Registrierung homöopathischer Arzneispezialitäten.
* @nicht-modelliert p18b/abs1: Zuständigkeit der Behörde.
* @nicht-modelliert p18b/abs2: Zuständigkeit der Behörde.
* @nicht-modelliert p18b/abs3/satz1: Feststellung durch Bescheid, wenn die Unterlagen nicht zum pädiatrischen Prüfkonzept passen; eine Beurteilung nach Unionsrecht.
* @nicht-modelliert p18b/abs3/satz2: Berücksichtigung einer Stellungnahme.
* @nicht-modelliert p18b/abs4: Zuständigkeit der Behörde.
* @nicht-modelliert p19a/abs3/satz2: Folgepflicht zum Risikomanagement ohne eigene Bedingung.
* @nicht-modelliert p19a/abs3/satz1: Einordnung der Verpflichtungen als Änderung der Zulassung und Auflage.
* @nicht-modelliert p19a/abs4/satz2: Empfehlung an die Inhaber zu einer gemeinsamen Studie.
* @nicht-modelliert p19a/abs5: Verordnungsermächtigung.
* @nicht-modelliert p19b: Unterrichtung der Agentur durch das Bundesamt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 bis 19b AMG: Auflagen, Verfahren im EWR, Ablehnungsgründe mit der Ausnahme für unvollständige Daten, nachträgliche Auflagen und Studien | `amg_ablehnung_bei_mangel`, `amg_unvollstaendige_daten_kein_ablehnungsgrund`

namespace AustrianLawLean.AMG.Bescheid

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## § 18 Abs 3 bis 5: Auflagen -/

/-- § 18 Abs 3 Satz 1: Muss die Zulassung oder Registrierung unter Bedingungen oder Auflagen erteilt werden?
    * @key p18/abs3/satz1 -/
def auflagenZwingend (gesundheit arzneimittelsicherheit seuchenbekaempfung : Wertung) : Wertung := oder gesundheit (oder arzneimittelsicherheit seuchenbekaempfung)

/-- § 18 Abs 4: Kann das Bundesamt vorschreiben, auch bestimmte Packungsgrößen in Verkehr zu bringen? Nur, soweit im Hinblick auf eine therapiegerechte Anwendung erforderlich.
    * @key p18/abs4 -/
def packungsgroessenAuflage (therapiegerechtErforderlich : Wertung) : Wertung := if therapiegerechtErforderlich == .nein then .nein else .offen

/-- § 18 Abs 5: Auflagen bei der Genehmigung für den Parallelimport: zwingend, wenn erforderlich, auch nachträglich möglich.
    * @key p18/abs5/satz1
    * @key p18/abs5/satz2 -/
def parallelimportAuflage (erforderlich : Wertung) (nachErteilung : Bool) : Wertung :=
  if nachErteilung then (if erforderlich == .nein then .nein else .offen) else erforderlich

/-! ## § 18a: Gegenseitige Anerkennung und dezentralisiertes Verfahren -/

/-- Welches Verfahren § 18a Abs 1, 2 und 5 anordnet. -/
inductive Verfahren where
  /-- Anerkennung im Verfahren nach Titel III Kapitel 4 der Richtlinie 2001/83/EG (Abs 1). -/
  | gegenseitigeAnerkennung
  /-- Österreich als Referenzmitgliedstaat erstellt Bericht und Entwürfe (Abs 2). -/
  | referenzmitgliedstaat
  /-- Aus § 18a ergibt sich nichts; Abs 1 und 2 gelten nur, wo ihre Bedingungen erfüllt sind. -/
  | nichts
  deriving DecidableEq, Repr

/-- § 18a Abs 1 und 2: `nachNovelle1996`: Antrag nach Inkrafttreten der Fassung BGBl. Nr. 379/1996 eingereicht; `geprueftOderZugelassenImEwr`: der Antrag wird in einem anderen EWR-Staat geprüft oder das Mittel ist dort zugelassen; `oesterreichAlsReferenz`: Österreich ist auf Ersuchen des Antragstellers Referenzmitgliedstaat.
    * @key p18a/abs1
    * @key p18a/abs2 -/
def verfahren (nachNovelle1996 geprueftOderZugelassenImEwr oesterreichAlsReferenz : Bool) : Verfahren :=
  if nachNovelle1996 && geprueftOderZugelassenImEwr then .gegenseitigeAnerkennung
  else if oesterreichAlsReferenz && !geprueftOderZugelassenImEwr then .referenzmitgliedstaat
  else .nichts

/-- § 18a Abs 5: Gelten Abs 1 und 2 für die Anmeldung einer traditionellen pflanzlichen Arzneispezialität? Nur mit einer gemeinschaftlichen Pflanzenmonographie oder einem Listenstoff.
    * @key p18a/abs5 -/
def verfahrenAuchPflanzlich (monographie listenstoff : Bool) : Wertung := ofBool (monographie || listenstoff)

/-! ## § 19: Ablehnung -/

/-- Die Gründe des § 19 Abs 1. Jeder ist eine Wertung der Behörde oder eine feststehende Tatsache. -/
structure Gruende where
  /-- Z 1: Antragsteller nach § 9 nicht berechtigt. -/
  nichtBerechtigt : Wertung
  /-- Z 2 erster Teil: unrichtige Angaben im Antrag oder in den Unterlagen. -/
  unrichtig : Wertung
  /-- Z 2 übriger Teil, soweit Daten über Sicherheit oder Wirksamkeit fehlen oder nicht zureichen. -/
  datenUnvollstaendig : Wertung
  /-- Z 2 übriger Teil, soweit anderes fehlt (Antrag, Qualität, Formalien). -/
  sonstUnvollstaendig : Wertung
  /-- Z 3: nicht gesichert, dass keine unvertretbare schädliche Wirkung besteht. -/
  schaedlich : Wertung
  /-- Z 4: Stoffe, deren Unbedenklichkeit nicht gesichert ist. -/
  bedenklicheStoffe : Wertung
  /-- Z 5: Qualität nicht auf dem Stand der Wissenschaft. -/
  qualitaet : Wertung
  /-- Z 6: widerspricht einer Verordnung nach § 5 Abs 1. -/
  verordnungP5 : Wertung
  /-- Z 7: Name oder Angaben zur Irreführung geeignet. -/
  irrefuehrend : Wertung
  /-- Z 8: Wirksamkeit nicht ausreichend nachgewiesen. -/
  wirksamkeitNichtNachgewiesen : Wertung
  /-- Z 9: keine zweckmäßige Zubereitung. -/
  unzweckmaessig : Wertung
  /-- Z 10: Handelspackungen gesundheitlich bedenklich oder unzweckmäßig. -/
  packungenBedenklich : Wertung
  /-- Z 11 bis 13: Entwurf von Kennzeichnung, Gebrauchsinformation oder Fachinformation entspricht nicht § 17, § 16 oder § 15 bzw. einer Verordnung dazu. -/
  entwuerfeMangelhaft : Wertung
  /-- Z 14: nichtklinische Versuche nicht nach dem Stand der Wissenschaft. -/
  nichtklinisch : Wertung
  /-- Z 15: klinische Daten nicht geeignet. -/
  klinischeDaten : Wertung
  /-- Z 16: gleich lautender Antrag oder Zulassung in einem anderen EWR-Staat. -/
  parallelerAntrag : Wertung
  /-- Der Antrag wird im Verfahren nach § 18a geführt (Spannung im Kopf). -/
  imVerfahrenNach18a : Bool

/-- Kein Grund liegt vor. -/
def keinGrund : Gruende := ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, false⟩

/-- Z 16 mit § 18a Abs 1: Trägt der parallele Antrag oder die Zulassung im EWR die Ablehnung? -/
def parallelerGrund (g : Gruende) : Wertung :=
  if g.imVerfahrenNach18a then (if g.parallelerAntrag == .nein then .nein else .offen) else g.parallelerAntrag

/-- Die Gründe, die der Nachweis nach Abs 3 nicht berührt. -/
def uebrigeGruende (g : Gruende) : Wertung :=
  oder g.nichtBerechtigt (oder g.unrichtig (oder g.sonstUnvollstaendig (oder g.qualitaet (oder g.verordnungP5 (oder g.irrefuehrend
    (oder g.unzweckmaessig (oder g.packungenBedenklich (oder g.entwuerfeMangelhaft (oder g.nichtklinisch (parallelerGrund g))))))))))

/-- Die Gründe, bei denen offen ist, ob der Nachweis nach Abs 3 sie überwindet (Z 3, 4 und 15). -/
def sicherheitsgruende (g : Gruende) : Wertung := oder g.schaedlich (oder g.bedenklicheStoffe g.klinischeDaten)

/-- § 19 Abs 1 und 3: Muss der Antrag auf Zulassung abgelehnt werden? `datenNachweis`: der Antragsteller weist nach, dass er aus den Gründen des Anhangs I der Richtlinie 2001/83/EG keine vollständigen Daten vorlegen kann.
    * @key p19/abs1/satz1
    * @key p19/abs1/z1-16
    * @key p19/abs3/satz1 -/
def ablehnen (g : Gruende) (datenNachweis : Wertung) : Wertung :=
  let daten := oder g.datenUnvollstaendig g.wirksamkeitNichtNachgewiesen
  oder (uebrigeGruende g)
    (match datenNachweis with
     | .nein => oder daten (sicherheitsgruende g)
     | .ja => if sicherheitsgruende g == .nein then .nein else .offen
     | .offen => if oder daten (sicherheitsgruende g) == .nein then .nein else .offen)

/-- § 19 Abs 2: Muss ein Antrag auf Genehmigung für den Parallelimport abgelehnt werden? Zu den Gründen des Abs 1 (sinngemäß) treten: Wirkstoffe nach Art und Menge, Hilfsstoffe mit Auswirkung auf Wirksamkeit, Qualität und Unbedenklichkeit, andere therapeutisch relevante Unterschiede, übrige Voraussetzungen des § 10c.
    * @key p19/abs2 -/
def parallelimportAblehnen (gruendeNachAbs1 wirkstoffeWeichenAb hilfsstoffeMitAuswirkung sonstigeRelevant p10cNichtErfuellt : Wertung) : Wertung :=
  oder gruendeNachAbs1 (oder wirkstoffeWeichenAb (oder hilfsstoffeMitAuswirkung (oder sonstigeRelevant p10cNichtErfuellt)))

/-- Was eine Zulassung nach § 19 Abs 3 mit sich bringt. -/
inductive FolgeAbs3 where
  /-- Bedingungen oder Auflagen zu Sicherheit, Meldung von Zwischenfällen und Maßnahmen (Satz 2). -/
  | auflagen
  /-- Jährliche Evaluierung der Zulassungsvoraussetzungen (Satz 3). -/
  | jaehrlicheEvaluierung
  /-- Jährliche Vorlage aller aktualisierten Daten durch den Inhaber (Satz 4). -/
  | jaehrlicheDaten
  deriving DecidableEq, Repr

/-- § 19 Abs 3 Satz 2 bis 4: Wird die Zulassung trotz unvollständiger Daten erteilt, so nur mit Auflagen, und mit jährlicher Evaluierung und Datenvorlage, solange die Daten fehlen.
    * @key p19/abs3/satz2
    * @key p19/abs3/satz3
    * @key p19/abs3/satz4 -/
def folgenAbs3 (zugelassenNachAbs3 datenVollstaendig : Bool) : List FolgeAbs3 :=
  if !zugelassenNachAbs3 then [] else if datenVollstaendig then [.auflagen] else [.auflagen, .jaehrlicheEvaluierung, .jaehrlicheDaten]

/-! ## § 19a: Nachträgliche Auflagen und Studien -/

/-- § 19a Abs 1: Dürfen Auflagen nach § 18 Abs 3 nachträglich vorgeschrieben werden? Nur nach Anhörung des Inhabers; ‚können‘.
    * @key p19a/abs1 -/
def nachtraeglicheAuflage (inhaberAngehoert : Bool) : Wertung := if inhaberAngehoert then .offen else .nein

/-- Die Studien des § 19a Abs 2. -/
inductive Studie where
  | unbedenklichkeit
  | wirksamkeit
  deriving DecidableEq, Repr

/-- § 19a Abs 2 Satz 1 und 2: Muss diese Studie vorgeschrieben werden? Unbedenklichkeitsstudie bei Bedenken hinsichtlich der Risiken, Wirksamkeitsstudie, wenn Erkenntnisse auf eine erhebliche Korrektur früherer Bewertungen hindeuten. Das Fehlen des Anlasses sagt nichts über Auflagen nach Abs 1.
    * @key p19a/abs2/satz1
    * @key p19a/abs2/satz2 -/
def studieVorzuschreiben (s : Studie) (risikobedenken wirksamkeitErheblichZuKorrigieren : Wertung) : Wertung :=
  match s with
  | .unbedenklichkeit => risikobedenken
  | .wirksamkeit => wirksamkeitErheblichZuKorrigieren

/-- § 19a Abs 2 Satz 3: Enthält die Vorschreibung Ziele, Zeitrahmen und Vorlage der Ergebnisse?
    * @key p19a/abs2/satz3 -/
def vorschreibungVollstaendig (ziele zeitrahmen vorlageErgebnisse : Bool) : Bool := ziele && zeitrahmen && vorlageErgebnisse

/-- § 19a Abs 4 Satz 1: Muss der Ausschuss für Risikobewertung (PRAC) befasst werden? Wenn die Bedenken mehr als eine Arzneispezialität betreffen.
    * @key p19a/abs4/satz1 -/
def pracBefassen (betroffeneSpezialitaeten : Nat) : Bool := decide (2 ≤ betroffeneSpezialitaeten)

/-! ## Sätze -/

/-- **Ein Mangel genügt:** Jeder Grund des § 19 Abs 1 führt ohne Datennachweis zur Ablehnung; ohne Grund keine. -/
theorem amg_ablehnung_bei_mangel :
    ablehnen keinGrund .nein = .nein ∧ ablehnen { keinGrund with nichtBerechtigt := .ja } .nein = .ja ∧ ablehnen { keinGrund with unrichtig := .ja } .nein = .ja ∧
    ablehnen { keinGrund with datenUnvollstaendig := .ja } .nein = .ja ∧ ablehnen { keinGrund with sonstUnvollstaendig := .ja } .nein = .ja ∧ ablehnen { keinGrund with schaedlich := .ja } .nein = .ja ∧
    ablehnen { keinGrund with bedenklicheStoffe := .ja } .nein = .ja ∧ ablehnen { keinGrund with qualitaet := .ja } .nein = .ja ∧
    ablehnen { keinGrund with verordnungP5 := .ja } .nein = .ja ∧ ablehnen { keinGrund with irrefuehrend := .ja } .nein = .ja ∧
    ablehnen { keinGrund with wirksamkeitNichtNachgewiesen := .ja } .nein = .ja ∧ ablehnen { keinGrund with unzweckmaessig := .ja } .nein = .ja ∧
    ablehnen { keinGrund with packungenBedenklich := .ja } .nein = .ja ∧ ablehnen { keinGrund with entwuerfeMangelhaft := .ja } .nein = .ja ∧
    ablehnen { keinGrund with nichtklinisch := .ja } .nein = .ja ∧ ablehnen { keinGrund with klinischeDaten := .ja } .nein = .ja ∧
    ablehnen { keinGrund with parallelerAntrag := .ja } .nein = .ja ∧ ablehnen { keinGrund with parallelerAntrag := .ja, imVerfahrenNach18a := true } .nein = .offen ∧
    ablehnen { keinGrund with imVerfahrenNach18a := true } .nein = .nein := by
  decide

/-- **Datenlücken mit Nachweis:** Kann der Antragsteller nachweisen, dass er keine vollständigen Daten haben kann, ist die Unvollständigkeit kein Ablehnungsgrund; andere Mängel bleiben, bei Bedenken zur Unbedenklichkeit ist es offen. -/
theorem amg_unvollstaendige_daten_kein_ablehnungsgrund :
    ablehnen { keinGrund with datenUnvollstaendig := .ja, wirksamkeitNichtNachgewiesen := .ja } .ja = .nein ∧
    ablehnen { keinGrund with datenUnvollstaendig := .ja, qualitaet := .ja } .ja = .ja ∧ ablehnen { keinGrund with sonstUnvollstaendig := .ja } .ja = .ja ∧
    ablehnen { keinGrund with bedenklicheStoffe := .ja } .ja = .offen ∧ ablehnen { keinGrund with klinischeDaten := .ja } .ja = .offen ∧
    ablehnen { keinGrund with schaedlich := .ja } .ja = .offen ∧ ablehnen { keinGrund with schaedlich := .offen } .ja = .offen ∧
    ablehnen { keinGrund with datenUnvollstaendig := .ja } .offen = .offen ∧ ablehnen { keinGrund with schaedlich := .ja } .offen = .offen ∧ ablehnen keinGrund .offen = .nein ∧
    ablehnen keinGrund .ja = .nein := by
  decide

/-- Auflagen, Verfahren, Parallelimport und Studien. -/
theorem amg_auflagen_und_verfahren_beispiele :
    auflagenZwingend .nein .nein .nein = .nein ∧ auflagenZwingend .ja .nein .nein = .ja ∧ auflagenZwingend .nein .ja .nein = .ja ∧ auflagenZwingend .nein .nein .ja = .ja ∧
    packungsgroessenAuflage .nein = .nein ∧ packungsgroessenAuflage .ja = .offen ∧
    parallelimportAuflage .ja false = .ja ∧ parallelimportAuflage .nein false = .nein ∧ parallelimportAuflage .ja true = .offen ∧ parallelimportAuflage .nein true = .nein ∧
    verfahren true true false = .gegenseitigeAnerkennung ∧ verfahren false true false = .nichts ∧ verfahren true false true = .referenzmitgliedstaat ∧
    verfahren true false false = .nichts ∧ verfahren false true true = .nichts ∧
    verfahrenAuchPflanzlich false false = .nein ∧ verfahrenAuchPflanzlich true false = .ja ∧ verfahrenAuchPflanzlich false true = .ja ∧
    parallelimportAblehnen .nein .nein .nein .nein .nein = .nein ∧ parallelimportAblehnen .ja .nein .nein .nein .nein = .ja ∧
    parallelimportAblehnen .nein .ja .nein .nein .nein = .ja ∧ parallelimportAblehnen .nein .nein .ja .nein .nein = .ja ∧
    parallelimportAblehnen .nein .nein .nein .ja .nein = .ja ∧ parallelimportAblehnen .nein .nein .nein .nein .ja = .ja ∧
    folgenAbs3 true false = [.auflagen, .jaehrlicheEvaluierung, .jaehrlicheDaten] ∧ folgenAbs3 true true = [.auflagen] ∧ folgenAbs3 false false = [] ∧
    nachtraeglicheAuflage true = .offen ∧ nachtraeglicheAuflage false = .nein ∧
    studieVorzuschreiben .unbedenklichkeit .ja .nein = .ja ∧ studieVorzuschreiben .wirksamkeit .ja .nein = .nein ∧
    studieVorzuschreiben .unbedenklichkeit .nein .ja = .nein ∧ studieVorzuschreiben .wirksamkeit .nein .ja = .ja ∧
    vorschreibungVollstaendig true true true = true ∧ vorschreibungVollstaendig false true true = false ∧ vorschreibungVollstaendig true false true = false ∧
    vorschreibungVollstaendig true true false = false ∧
    pracBefassen 2 = true ∧ pracBefassen 1 = false := by
  decide

end AustrianLawLean.AMG.Bescheid
