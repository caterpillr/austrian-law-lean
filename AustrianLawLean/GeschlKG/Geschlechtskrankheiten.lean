import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Geschlechtskrankheiten: Meldepflicht, Militärentlassene, Kosten und Strafen (GeschlKG §§ 4, 7, 9, 10, 12)

Fassung: RIS, Geschlechtskrankheitengesetz (Gesetzesnummer 10010244), geltende Fassung vom 28. Dezember 2026. Gesetz vom 22. August 1945,
StGBl. Nr. 152/1945; Änderungen BGBl. Nr. 54/1946, BGBl. Nr. 345/1993 und BGBl. I Nr. 98/2001. Dokumentnummern: § 4 `NOR12129671`,
§ 7 `NOR12129674`, § 9 `NOR12129676`, § 10 `NOR12129677` (alle ab 16. September 1945), § 12 `NOR40021262` (ab 1. Januar 2002, Euro-Beträge).

Zitate (wörtlich, RIS):
* **§ 4 Abs 1:** „Jeder Arzt, der in Ausübung seines Berufes von einer Geschlechtskrankheit Kenntnis erhält, ist zur Meldung des
  Falles verpflichtet, wenn eine Weiterverbreitung der Krankheit zu befürchten ist oder sich der Kranke der ärztlichen Behandlung,
  beziehungsweise Beobachtung entzieht.“
* **§ 7:** „Aus dem Militärverband entlassene Geschlechtskranke und ansteckungsverdächtige Personen haben längstens innerhalb von zwei Wochen nach erfolgter Entlassung dem für sie zuletzt zuständig gewesenen Militärarzt den Nachweis darüber zu erbringen, daß sie
  in der Behandlung eines zur Ausübung der Praxis in Österreich berechtigten Arztes […] stehen […]. Wird der Militärbehörde dieser
  Nachweis nicht innerhalb von längstens zwei Wochen nach Entlassung erbracht, hat diese […] die Anzeige zu erstatten.“
* **§ 9 Abs 1 lit a:** „Verboten ist: a) die briefliche Behandlung von Geschlechtskrankheiten […]; b) […] die Behandlung
  Geschlechtskranker durch Ärzte ohne eigener Wahrnehmung (Fernbehandlung).“
* **§ 10 Abs 1:** „Die Kosten der Behandlung und der etwa angeordneten ärztlichen Überwachung der an einer anzeigepflichtigen
  Geschlechtskrankheit erkrankten mittellosen Person hat der örtlich zuständige Fürsorgeverband dann zu tragen, wenn der Erkrankte
  (zu Überwachende) nicht für den Krankheitsfall bei einem Träger der Sozialversicherung krankenversichert ist.“
* **§ 10 Abs 2:** „Ist der Erkrankte (zu Überwachende) nach den Vorschriften über die Sozialversicherung krankenversichert (als
  Angehöriger mitversichert), so hat der Träger der Sozialversicherung alle aus der Behandlung und Überwachung erwachsende Kosten zu
  tragen, auch wenn dem Erkrankten im Einzelfall ein Anspruch auf die Leistung nicht zusteht.“
* **§ 12 Abs 1 VStG** (`NOR40024043`): „Eine längere als eine sechswöchige Freiheitsstrafe darf nicht verhängt werden.“ Die
  sechs und zwei Monate Arrest des § 12 GeschlKG sind darum heute auf sechs Wochen begrenzt.
* **§ 12 Abs 1:** „[…] werden […] als Verwaltungsübertretung von der Bezirksverwaltungsbehörde […] mit Geld bis zu 360 Euro oder mit
  Arrest bis zu sechs Monaten bestraft.“ **§ 12 Abs 2:** „[…] mit Geld bis zu 70 Euro oder mit Arrest bis zu zwei Monaten bestraft.“

Rechtsprechung: Der OGH (17 Os 5/12g) nennt das Gesetz nur im Sachverhalt (Anzeige wegen Überschreitung nach diesem Gesetz), ohne Aussage zu seinen Tatbeständen; zu den Tatbeständen des § 4 oder § 10 wurde im RIS
keine Entscheidung zitierbar gefunden (OGH, VwGH, VfGH, BVwG: die Suchen nach dem Titel sind Volltextsuchen mit Randtreffern).

Lesarten des Modells:
* **Kenntnis** (§ 4 Abs 1): die Tatsache, dass der Arzt in Ausübung des Berufes Kenntnis erhält, ist Eingabe.
* **Weiterverbreitung „zu befürchten“** ist eine Wertung des Arztes (`Wertung.Wertung`, keine Voreinstellung).
* **Anzeigepflichtig** (§ 10 Abs 1 und 2) ist eine Eingabe: das Gesetz nennt die Krankheiten in § 1, sagt aber nicht, welche davon
  anzeigepflichtig sind; das Modell rechnet § 10 nur dann, wenn die Eingabe es bejaht.
* **Mittellos** (§ 10 Abs 1) ist eine Tatsache der Eingabe, die das Gesetz nicht definiert.
* **Nachweisfrist** (§ 7): „längstens innerhalb von zwei Wochen“. Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den
  nächsten Werktag (Art 5 EuFrÜb, den der VwGH 14. 12. 1995, 95/18/0786, auf materiellrechtliche Fristen des Verwaltungsrechts
  anwendet; die Anwendung auf § 7 ist eine Lesart).

## Geltungsbeginn

Das Gesetz gilt seit 16. September 1945 (Wirksamkeitsbeginn; § 15 gelesen). § 12 gilt in der Fassung ab 1. Januar 2002 mit
Euro-Beträgen (`NOR40021262`); `strafrahmenAm` gibt für Verstöße davor `none` (frühere Beträge nicht gelesen).

## Befunde

* **Die Meldepflicht hängt an der Weiterverbreitung oder dem Entziehen.** Ohne Kenntnis des Arztes entsteht keine Pflicht; mit
  Entziehen ist sie gegeben, ganz gleich wie die Befürchtung ausfällt (`meldepflicht_bei_entziehen`, `keine_kenntnis_keine_pflicht`).
* **Die Nachweisfrist nach dem Militär.** Ein Ende an einem Samstag rückt auf den nächsten Werktag (`militaer_frist_samstag`).
* **Kosten gelten nur für anzeigepflichtige Krankheiten.** Bei einer anzeigepflichtigen Krankheit folgen sie der Krankenversicherung,
  nicht der Mittellosigkeit allein: ein krankenversicherter Angehöriger wird vom Träger der Sozialversicherung versorgt, auch ohne
  Anspruch im Einzelfall; der Fürsorgeverband trägt nur bei Mittellosigkeit und fehlender Versicherung (`kosten_versichert_sv`,
  `kosten_mittellos_fuersorge`). Nicht mittellos und nicht versichert: der Text sagt nichts (`geschlkg_kosten_nicht_geregelt`). Nicht
  anzeigepflichtig: `kosten_nicht_anzeigepflichtig`.
* **Strafen nach § 12 hängen am Verbot.** Verstöße gegen § 9 Abs 1 bis 360 Euro, sonstige Verstöße bis 70 Euro
  (`strafrahmen_verbot_hoeher`); Arrest in beiden Fällen höchstens sechs Wochen (§ 12 VStG).

## Nicht modelliert

* **§ 1** (Krankheiten: Tripper, Syphilis, weicher Schanker, Lymphogranuloma inguinale): Aufzählung, die die Pflicht des § 4 nicht
  unmittelbar ergänzt; die Liste ist Eingabe der Krankheitsart. Die Abgrenzung zu anderen Krankheiten (AIDS, § 4 AIDSG) nicht geprüft.
* **§ 3** (Untersuchung Krankheitsverdächtiger), **§ 5 und § 6** (Vorladung, Einweisung, Spitalaufnahme, Überwachung): Verfahren der
  Sanitätsbehörde, nicht gerechnet.
* **§ 8** (Belehrung), **§ 9 Abs 1 lit b und Abs 2** (Ankündigung in der Tagespresse, Fachpresse): nicht modelliert.
* **§ 11** (weitergehende Meldung durch Verordnung nach Abs 1, Vorschriften nach Abs 2 bis 4, Muster Anlage A): im Wortlaut gesehen,
  nicht modelliert; die Verordnungen sind nicht gelesen. Die Meldepflicht des § 4 gilt, wo eine Verordnung nichts anderes sagt.
* **§ 12a** (Übertragung in Kenntnis: Strafen nach § 393 des Strafgesetzes, im Gesetz so genannt): nicht modelliert.
* **§ 12 Abs 1 und 2 weiter**: „sofern nicht nach anderen Vorschriften eine strengere Bestrafung stattfindet“ und bei erschwerenden
  Umständen Arrest und Geld nebeneinander: nicht modelliert; der Rahmen ist der Höchstsatz ohne diese Regeln.
* **§ 13** (Wirkung von Berufungen ohne aufschiebende Wirkung): Der Begriff ‚Berufung‘ ist nach der Neuordnung der Verwaltungsgerichte
  zu prüfen (Beschwerde); nicht entschieden.
* **§ 14 und § 15**: Portofreiheit und Aufhebung älterer Vorschriften (1945), keine Rechtsfolge, die gerechnet würde.
* **Verwaltungsstrafrecht** (VStG): Verfolgungsverjährung (§ 31 VStG) und Strafbemessung (§ 19 VStG) gelten daneben und sind nicht
  modelliert. Die Beträge (360 und 70 Euro) sind die Höchstsätze im RIS-Text.
* **Zeitgrenzen**: § 12 gilt in der Fassung ab 1. Januar 2002 mit Euro-Beträgen (`NOR40021262`). Für Verstöße davor (frühere Beträge) ist
  das Modell nicht gedacht; die frühere Fassung ist nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 4, 7, 9, 10, 12 GeschlKG | `meldepflicht`, `militaerNachweisRechtzeitig`, `kostentraeger`, `strafrahmenAm`

namespace AustrianLawLean.GeschlKG

open AustrianLawLean.Grundlagen

/-- Die Meldepflicht des § 4 Abs 1 für einen Arzt. Alle Eingaben sind Tatsachen, außer der Befürchtung (Wertung). -/
structure Meldefall where
  /-- Der Arzt erhält die Kenntnis in Ausübung seines Berufes (Tatsache). -/
  kenntnis : Bool
  /-- Der Kranke entzieht sich der ärztlichen Behandlung oder Beobachtung (Tatsache). -/
  entzieht : Bool
  /-- Eine Weiterverbreitung ist zu befürchten (Wertung des Arztes, ohne Voreinstellung). -/
  weiterverbreitung : Wertung.Wertung

/-- § 4 Abs 1: keine Pflicht ohne Kenntnis; mit Entziehen Pflicht; sonst hängt sie an der Befürchtung. -/
def meldepflicht (f : Meldefall) : Wertung.Wertung :=
  if !f.kenntnis then .nein
  else if f.entzieht then .ja
  else f.weiterverbreitung

/-- § 4 Abs 1: ohne Kenntnis des Arztes entsteht keine Meldepflicht (Beispiel, auch bei Entziehen und offener Befürchtung). -/
theorem keine_kenntnis_keine_pflicht :
    meldepflicht ⟨false, true, .offen⟩ = .nein := rfl

/-- § 4 Abs 1: das Entziehen macht meldepflichtig, auch wenn die Befürchtung verneint wird (Beispiel). -/
theorem meldepflicht_bei_entziehen :
    meldepflicht ⟨true, true, .nein⟩ = .ja := rfl

/-- § 4 Abs 1: ohne Entziehen hängt die Pflicht an der Befürchtung (Beispiel: offen bleibt offen). -/
theorem meldepflicht_befuerchtung_offen : meldepflicht ⟨true, false, .offen⟩ = .offen := rfl

/-- Ob der Nachweis nach der Militärentlassung rechtzeitig ist (§ 7: längstens zwei Wochen nach der Entlassung `entlassung`,
Nachweis am Tag `nachweis`). Ende ist der vierzehnte Tag danach; ein freier letzter Tag rückt nach Art 5 EuFrÜb (Lesart, siehe Kopf). -/
def militaerNachweisRechtzeitig (entlassung nachweis : Datum) : Wertung.Wertung :=
  if entlassung.jahr < 2000 then .offen  -- Tageszählung erst ab 2000
  else ((Fristende.Fristfunktion.handlung .art5).ende Fristende.argKalender (Datum.plusTage entlassung 14).toTag).rechtzeitig nachweis.toTag

/-- § 7 (Beispiel): Entlassung am Donnerstag, 1. Oktober 2026; Ende am Donnerstag, 15. Oktober: rechtzeitig am 15. Oktober. -/
theorem militaer_frist_donnerstag : militaerNachweisRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 15⟩ = .ja := by decide

/-- § 7: am Tag nach dem Ende (16. Oktober 2026) ist der Nachweis verspätet, da der 15. ein Donnerstag und kein freier Tag ist. -/
theorem militaer_frist_nach_ende : militaerNachweisRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 16⟩ = .nein := by decide

/-- § 7: Entlassung am Samstag, 1. August 2026; das rechnerische Ende ist Samstag, der 15. August. Der Nachweis am Montag, 17. August,
ist rechtzeitig, am 18. August nicht. -/
theorem militaer_frist_samstag : militaerNachweisRechtzeitig ⟨2026, 8, 1⟩ ⟨2026, 8, 17⟩ = .ja ∧
    militaerNachweisRechtzeitig ⟨2026, 8, 1⟩ ⟨2026, 8, 18⟩ = .nein := by decide

/-- Wer die Kosten trägt (§ 10). -/
inductive Kostentraeger where
  | sozialversicherung
  | fuersorgeverband
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 10: die Kosten gelten nur für die anzeigepflichtige Geschlechtskrankheit (Eingabe). Dann: krankenversichert (auch als
Angehöriger mitversichert) → Sozialversicherung (Abs 2). Nicht versichert und mittellos → Fürsorgeverband (Abs 1). Nicht versichert
und nicht mittellos: der Text sagt nichts, `nichtGeregelt`. -/
def kostentraeger (anzeigepflichtig krankenversichert mittellos : Bool) : Kostentraeger :=
  if !anzeigepflichtig then .nichtGeregelt
  else if krankenversichert then .sozialversicherung
  else if mittellos then .fuersorgeverband
  else .nichtGeregelt

/-- § 10 Abs 2: die Versicherung gewinnt, auch wenn mittellos ist (Beispiel). -/
theorem kosten_versichert_sv : kostentraeger true true true = .sozialversicherung := rfl

/-- § 10 Abs 1: anzeigepflichtig, mittellos und nicht versichert: der Fürsorgeverband (Beispiel). -/
theorem kosten_mittellos_fuersorge : kostentraeger true false true = .fuersorgeverband := rfl

/-- § 10: anzeigepflichtig, nicht mittellos und nicht versichert: der Text sagt nichts (Beispiel). -/
theorem geschlkg_kosten_nicht_geregelt : kostentraeger true false false = .nichtGeregelt := rfl

/-- § 10 Abs 1 nennt nur die anzeigepflichtige Krankheit: ist sie es nicht, sagt der Text nichts (Beispiel). -/
theorem kosten_nicht_anzeigepflichtig : kostentraeger false true true = .nichtGeregelt := rfl

/-- Der Strafrahmen nach § 12 Abs 1 und 2: Geld in Cent und Arrest in Wochen (Höchstsätze, mit § 12 VStG). -/
structure Strafrahmen where
  geldCent : Nat
  arrestWochen : Nat
  deriving DecidableEq, Repr

/-- § 12 Abs 1: Verstoß gegen § 9 Abs 1: bis 360 Euro oder Arrest; der Wortlaut nennt sechs Monate, § 12 VStG begrenzt auf sechs Wochen. -/
def strafrahmenVerbot : Strafrahmen := ⟨36000, 6⟩

/-- § 12 Abs 2: sonstige Vorschriften: bis 70 Euro oder Arrest; der Wortlaut nennt zwei Monate, § 12 VStG begrenzt auf sechs Wochen. -/
def strafrahmenSonst : Strafrahmen := ⟨7000, 6⟩

/-- Ab wann die Euro-Beträge des § 12 gelten (`NOR40021262`). -/
def geltungsbeginnStrafe : Datum := ⟨2002, 1, 1⟩

/-- Der Strafrahmen für einen Verstoß am Tag `tat`: vor dem 1. Januar 2002 `none`. -/
def strafrahmenAm (tat : Datum) (s : Strafrahmen) : Option Strafrahmen :=
  if Datum.le geltungsbeginnStrafe tat then some s else none

/-- § 12: Der Verstoß gegen das Verbot des § 9 Abs 1 hat die höhere Geldstrafe; der Arrest ist in beiden Fällen auf sechs Wochen begrenzt. -/
theorem strafrahmen_verbot_hoeher :
    strafrahmenSonst.geldCent < strafrahmenVerbot.geldCent ∧
    strafrahmenSonst.arrestWochen = 6 ∧ strafrahmenVerbot.arrestWochen = 6 := by
  decide

/-- § 12 (Fassung ab 1. Januar 2002): vor dem Stichtag kein Rahmen im Modell, danach der des Verbots. -/
theorem geschlkg_strafrahmen_stichtag :
    strafrahmenAm ⟨2001, 12, 31⟩ strafrahmenVerbot = none ∧
    strafrahmenAm ⟨2002, 1, 1⟩ strafrahmenVerbot = some strafrahmenVerbot := by
  decide

end AustrianLawLean.GeschlKG
