import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.VersG.Ordnung
import AustrianLawLean.VwGVG.Beschwerde

/-!
# Entscheidungsbaum: Demonstration anmelden, Verbote, Auflösung

Fünf Bilder: Muss angezeigt werden (Bild 1), bis wann (Bild 2), schon untersagt und wer darf leiten (Bild 3), wo und wann nicht (Bild 4)
und was bei der Versammlung gilt (Bild 5).
Grundlage: §§ 2, 4, 5, 6, 7, 7a, 8, 9, 9a, 13, 14, 16, 19, 19a VersG (RIS, am 30. Dezember 2026 geltend; die Liste zum 1. Jänner 2027 zeigt
keine neue Fassung), § 86 StVO und §§ 7 und 13 VwGVG. Die Fragen nutzen die Modelle `VersG.Anzeige`, `VersG.Ordnung`, `VersG.Untersagung`,
`VwGVG.Beschwerde`. Die Grundrechte (Art 12 StGG, Art 11 EMRK) stehen auf der Seite.

## Rechtsprechung

Im Volltext für diese Bäume gelesen: VwGH 8. 4. 2024, Ro 2024/01/0001 (Veranstalter ist auch, wer als solcher auftritt oder führt; bloße
Teilnahme an einer nicht angezeigten Versammlung ist nicht nach § 19 strafbar), VfGH 7. 3. 2019, E3224/2018 (Beschwerde auch nach dem Termin;
Untersagung nur als letztes Mittel), VfGH 30. 11. 1995, B2229/94 (Spontanversammlung: als Versammlung geschützt; ob die unterlassene Anzeige
straflos ist, wird im Einzelfall beurteilt) und VfGH 6. 10. 2011, B877/10 (nicht angemeldete Spontanversammlung). Die übrigen Aussagen
stützen sich auf die Module und ihre Rechtssätze.

## Befunde

* **Was unklar ist, führt zur Anzeige (`anmelden_unklar_nie_frei`):** ‚Keine Anzeige‘ setzt ein ausdrückliches ‚ja‘ zu einer Ausnahme oder ein
  ausdrückliches ‚nein‘ zu Veranstalter oder Versammlung voraus.
* **Die Fristen sind die des Modells (`frist_wie_modell`):** 48 Stunden, bei Teilnahme fremder Staaten eine Woche.
* **Spontan bleibt offen (`spontan_nie_frei`).**
* VwGH Ro 2024/01/0001 nennt in Rz 16 eine Frist von 24 Stunden; die geltende Fassung des § 2 Abs 1 (BGBl I 63/2017) nennt 48.

## Zweifel

* Ob die 48 Stunden an einem Wochenende weiterlaufen, ist offen (`VersG.Anzeige`); der Baum rechnet Stunden durch und rät zum frühen Einlangen.
* § 5 verlangt die hergebrachte Art; der Baum fragt sie für alle genannten Veranstaltungen und behandelt ‚unklar‘ wie ‚nein‘.
* Ob § 8 auch Unionsbürger trifft, ist offen (`VersG.Ordnung.auslaender`).
* § 19a verlangt nach der Lesart des Moduls Verstoß gegen das Vermummungsverbot und Waffe zusammen.
* §§ 7, 7a, 8, 9, 13 und 14 sprechen von ‚Versammlung‘, § 9a und § 12 von den ‚im § 2 erwähnten‘. Die Kästen zu geladenen Gästen nennen die
  ersten als weiter geltend; das ist der Wortlaut, keine gelesene Entscheidung.
* Ob Spontanität die Wochenfrist des § 2 Abs 1a berührt, ist nicht untersucht (Bild 2 sagt es).

## Nicht modelliert

* Ob die Zusammenkunft eine Versammlung ist, ob Spontanität vorliegt und ob eine Gefährdung besteht: Eingaben.
* Bewilligung nach § 82 StVO, Waffen nach dem Waffengesetz, Strafrecht (Sachbeschädigung, Nötigung), Lärm.
* Keine Aussage zu Anlass oder Inhalt einer Versammlung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbäume zur Demonstration (§§ 2, 4 bis 9a, 13, 14, 19, 19a VersG) | `anzeige_wie_modell`, `frist_wie_modell`, `anmelden_unklar_nie_frei`, `ort_wie_modell`, `ausland_wie_modell`, `waehrend_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.VersG.DiagrammDemonstration

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open VersG.Anzeige VersG.Ordnung
open VersG.Begriff (Einordnung)

inductive Blatt where
  | teilnehmer | keineVersammlung | gaeste | wahlbesprechung | brauchtum | weiterFrist
  | woche | zuSpaetWoche | anzeigen | spontan | zuSpaet
  | bescheid | weiterOrt | auslaender | unionsbuerger | bannmeile | schutzbereich | schutzOffen | drittstaat | behoerdePrueft
  | verlassen | gerichtStrafe | waffe | vermummt | teilnehmen
  deriving DecidableEq, Repr

/-- Was man weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  /-- Die Person lädt ein oder organisiert. -/
  veranstalter : Wertung
  versammlung : Wertung
  geladen : Wertung
  wahlbesprechung : Wertung
  brauchtum : Wertung
  fremdeStaaten : Wertung
  wocheZeit : Wertung
  zeit48 : Wertung
  spontan : Wertung
  bescheid : Wertung
  auslaender : Wertung
  unionsbuerger : Wertung
  parlament : Wertung
  andere : Wertung
  /-- Die Versammlung dient der politischen Tätigkeit von Drittstaatsangehörigen (§ 6 Abs 2). -/
  drittstaat : Wertung
  aufgeloest : Wertung
  waffe : Wertung
  vermummt : Wertung

def link (m n : Lean.Name) : String := docs m (m ++ n)
def urlPflicht : String := link `AustrianLawLean.VersG.Anzeige `pflicht
def urlFrist : String := link `AustrianLawLean.VersG.Anzeige `rechtzeitig
def urlBegriff : String := link `AustrianLawLean.VersG.Begriff `einordnen
def urlUntersagung : String := link `AustrianLawLean.VersG.Untersagung `untersagung
def urlParagraph8 : String := link `AustrianLawLean.VersG.Ordnung `verbotNachParagraph8
def urlParagraph7 : String := link `AustrianLawLean.VersG.Ordnung `verbotNachParagraph7
def urlParagraph7a : String := link `AustrianLawLean.VersG.Ordnung `verbotNachParagraph7a
def urlVermummung : String := link `AustrianLawLean.VersG.Ordnung `vermummungFolge
def urlWaffe : String := link `AustrianLawLean.VersG.Ordnung `verbotNachParagraph9a
def urlAufloesung : String := link `AustrianLawLean.VersG.Anzeige `verlassenspflicht
def urlBeschwerde : String := link `AustrianLawLean.VwGVG.Beschwerde `beschwerdefristWochen
def urlGericht : String := link `AustrianLawLean.VersG.Ordnung `strafbarNachParagraph19a

def nor2 : String := "NOR40193087"
def nor4 : String := "NOR12004655"
def nor5 : String := "NOR12004656"
def nor6 : String := "NOR40193088"
def nor7 : String := "NOR12006856"
def nor7a : String := "NOR40193093"
def nor8 : String := "NOR12004658"
def nor9 : String := "NOR40034322"
def nor9a : String := "NOR40034323"
def nor14 : String := "NOR12004662"
def nor18 : String := "NOR40154784"
def nor19a : String := "NOR40154785"

def jn (id text : String) (wert : Lage → Wertung) (nor url : String) (ja nein offen : Baum Lage Blatt) : Baum Lage Blatt :=
  let antwort : Nat → String := fun i => if i = 0 then "ja" else if i = 1 then "nein" else "unklar"
  .frage { id, text, nor, url, zahl := 3, antwort := fun i => antwort i, wert := fun l => stelle (wert l) } (drei ja nein offen)

def brauchtumBaum : Baum Lage Blatt :=
  jn "brauchtum" "Hochzeitszug, Begräbnis,\nProzession, Wallfahrt, erlaubter\nGottesdienst, Brauchtumsfest\noder öffentliche Belustigung,\nin der hergebrachten Art?" Lage.brauchtum nor5 urlPflicht (.blatt .brauchtum) (.blatt .weiterFrist) (.blatt .weiterFrist)

def wahlBaum : Baum Lage Blatt :=
  jn "wahlbesprechung" "Wahlgespräch oder Treffen mit\nAbgeordneten, während eine Wahl\nausgeschrieben ist, nicht unter\nfreiem Himmel?" Lage.wahlbesprechung nor4 urlPflicht (.blatt .wahlbesprechung) brauchtumBaum brauchtumBaum

/-- Bild 1: Muss angezeigt werden? -/
def anmeldenBaum : Baum Lage Blatt :=
  jn "veranstalter" "Laden Sie ein, organisieren\noder führen Sie, oder treten\nSie als Veranstalter auf?" Lage.veranstalter nor2 urlPflicht
    (jn "versammlung" "Kommen mehrere Menschen, um\ngemeinsam zu wirken (Demo,\nKundgebung, Diskussion)? Nur\nFlugblätter oder Infostand: nein" Lage.versammlung nor2 urlBegriff
      (jn "geladen" "Kommen nur persönlich\nEingeladene, und Sie lassen\nsonst niemanden hinein?" Lage.geladen nor2 urlPflicht (.blatt .gaeste) wahlBaum wahlBaum)
      (.blatt .keineVersammlung)
      (jn "geladen" "Kommen nur persönlich\nEingeladene, und Sie lassen\nsonst niemanden hinein?" Lage.geladen nor2 urlPflicht (.blatt .gaeste) wahlBaum wahlBaum))
    (.blatt .teilnehmer)
    (.blatt .weiterFrist)

/-- Ab der Frage, ob noch 48 Stunden bleiben. -/
def stundenBaum : Baum Lage Blatt :=
  jn "zeit48" "Ist oder kann die Anzeige\nmindestens 48 Stunden vor\nBeginn bei der Behörde sein?" Lage.zeit48 nor2 urlFrist (.blatt .anzeigen)
    (jn "spontan" "Ist sie spontan entstanden, oder\nwäre das Warten dem Zweck\nzum Verhängnis geworden?" Lage.spontan nor2 urlFrist (.blatt .spontan) (.blatt .zuSpaet) (.blatt .spontan))
    (jn "spontan" "Ist sie spontan entstanden, oder\nwäre das Warten dem Zweck\nzum Verhängnis geworden?" Lage.spontan nor2 urlFrist (.blatt .spontan) (.blatt .zuSpaet) (.blatt .spontan))

def wocheBaum : Baum Lage Blatt :=
  jn "woche" "Ist oder kann die Anzeige\nmindestens eine Woche vor\nBeginn bei der Behörde sein?" Lage.wocheZeit nor2 urlFrist (.blatt .woche) (.blatt .zuSpaetWoche) (.blatt .zuSpaetWoche)

/-- Bild 2: Bis wann? -/
def fristBaum : Baum Lage Blatt :=
  jn "fremde" "Nehmen Vertreter fremder\nStaaten, internationaler\nOrganisationen oder anderer\nVölkerrechtssubjekte teil?" Lage.fremdeStaaten nor2 urlFrist wocheBaum stundenBaum wocheBaum

/-- Die Frage nach § 6 Abs 2. -/
def drittstaatBaum : Baum Lage Blatt :=
  jn "drittstaat" "Dient sie der politischen\nTätigkeit von Drittstaats-\nangehörigen?" Lage.drittstaat nor6 urlUntersagung (.blatt .drittstaat) (.blatt .behoerdePrueft) (.blatt .drittstaat)

/-- Bild 4: Wo und wann? -/
def ortBaum : Baum Lage Blatt :=
  jn "parlament" "Unter freiem Himmel, höchstens\n300 m vom Gebäude, während\nNationalrat, Bundesrat, Bundes-\nversammlung oder Landtag ver-\nsammelt ist (auch Pausen)?" Lage.parlament nor7 urlParagraph7
    (.blatt .bannmeile)
    (jn "andere" "Gleichzeitig mit einer anderen,\nrechtmäßigen Versammlung am\nselben Ort oder in deren\nSchutzbereich?" Lage.andere nor7a urlParagraph7a (.blatt .schutzbereich) drittstaatBaum (.blatt .schutzOffen))
    (.blatt .schutzOffen)

/-- Bild 3: Gibt es schon ein Verbot, und wer darf leiten? -/
def verbotBaum : Baum Lage Blatt :=
  jn "bescheid" "Haben Sie schon einen\nBescheid, der die\nVersammlung untersagt?" Lage.bescheid nor18 urlBeschwerde (.blatt .bescheid)
    (jn "auslaender" "Ist Veranstalter, ein Leiter oder\nOrdner nicht Österreicher, und\ngeht es um öffentliche Fragen?" Lage.auslaender nor8 urlParagraph8
      (jn "eu" "Sind diese Nicht-Österreicher\nalle Bürger eines EU-Staates?" Lage.unionsbuerger nor8 urlParagraph8 (.blatt .unionsbuerger) (.blatt .auslaender) (.blatt .unionsbuerger))
      (.blatt .weiterOrt) (.blatt .unionsbuerger))
    (.blatt .bescheid)

def waffeBaum : Baum Lage Blatt :=
  jn "vermummt-w" "Verhüllen Sie auch Ihr Gesicht,\num nicht erkannt zu werden, oder\nhaben Sie Dinge mit, die ihrem\nWesen nach die Feststellung\nder Identität verhindern sollen?" Lage.vermummt nor9 urlVermummung (.blatt .gerichtStrafe) (.blatt .waffe) (.blatt .gerichtStrafe)

/-- Bild 5: Während der Versammlung. -/
def waehrendBaum : Baum Lage Blatt :=
  jn "aufgeloest" "Wurde die Versammlung\nfür aufgelöst erklärt?" Lage.aufgeloest nor14 urlAufloesung (.blatt .verlassen)
    (jn "waffe" "Haben Sie eine Waffe oder Dinge,\ndie geeignet sind und hier nur\ndazu dienen, Gewalt gegen\nMenschen oder Sachen zu üben?" Lage.waffe nor9a urlWaffe
      waffeBaum
      (jn "vermummt" "Verhüllen Sie Ihr Gesicht, um\nnicht erkannt zu werden, oder\nhaben Sie Dinge mit, die ihrem\nWesen nach die Feststellung\nder Identität verhindern sollen?" Lage.vermummt nor9 urlVermummung (.blatt .vermummt) (.blatt .teilnehmen) (.blatt .vermummt))
      waffeBaum)
    (.blatt .verlassen)

def Blatt.text : Blatt → String
  | .teilnehmer => "Sie müssen nichts an-\nzeigen. Wer nur an einer\nnicht angezeigten Ver-\nsammlung teilnimmt, wird\ndafür nicht bestraft. Bei\nAuflösung sofort weg\n(Bild 5)."
  | .keineVersammlung => "Keine Anzeige nach dem\nVersammlungsgesetz. Auf\nStraßen kann eine Bewilli-\ngung nötig sein (Stand,\nAufbauten)."
  | .gaeste => "Keine Anzeige. Bannmeile,\nVermummungsverbot, Auf-\nlösung u. a. gelten trotz-\ndem (Bild 3 bis 5). Auf der\nStraße im Freien: 3 Tage\nvorher melden (StVO)."
  | .wahlbesprechung => "Das Versammlungsgesetz\ngilt dafür nicht: Wahl-\ngespräche während einer\nausgeschriebenen Wahl\nsind ausgenommen."
  | .brauchtum => "Das Versammlungsgesetz\ngilt dafür nicht. Auf der\nStraße: 3 Tage vorher melden\n(StVO), beim Begräbnis die\nBestattung 24 Stunden."
  | .weiterFrist => "Anzeigen: weiter mit\nBild 2."
  | .woche => "Schriftlich anzeigen:\nZweck, Ort, Zeit, Vertreter\nfremder Staaten. Muss eine\nWoche vorher bei der\nBehörde sein. Auf der\nStraße auch StVO."
  | .zuSpaetWoche => "Mit fremden Vertretern muss\ndie Anzeige eine Woche vor-\nher dort sein. Geht das\nnicht: verschieben oder ohne\nsie planen (Bild 2 neu). Bei\nSpontanversammlungen nicht\ngeklärt."
  | .anzeigen => "Schriftlich anzeigen:\nZweck, Ort, Zeit. Muss 48\nStunden vorher bei der\nPolizeidirektion oder\nBezirksbehörde sein. Auf\nder Straße: 3 Tage (StVO)."
  | .spontan => "Offen: Auch spontan ist sie\ngeschützt; das Fehlen der\nAnzeige allein rechtfertigt\nkeine Auflösung. Rat: gleich\nder Behörde melden. Ob es\nbestraft wird, prüft man im\nEinzelfall."
  | .zuSpaet => "Sind 48 Stunden nicht mehr\nzu schaffen: Beginn ver-\nschieben. Wer ohne Anzeige\nveranstaltet, dem droht bis\n720 Euro oder 6 Wochen\nArrest."
  | .weiterOrt => "Weiter mit Bild 4:\nOrt und Zeit."
  | .bescheid => "Binnen 4 Wochen ab Zustellung\nBeschwerde ans Landesver-\nwaltungsgericht, auch nach\ndem Termin. Nicht abhalten,\nbevor Sie geklärt haben, ob\ndas Verbot vorläufig gilt."
  | .auslaender => "Als Veranstalter, Ordner\noder Leiter nicht zulässig;\nbloßes Teilnehmen ist nicht\nerfasst. Mit Österreichern\nin allen diesen Aufgaben neu\nprüfen."
  | .unionsbuerger => "Offen: Nicht sicher, ob das\nVerbot trifft (für EU-Bürger\nhier nicht untersucht).\nVorher Rat holen, oder alle\ndiese Aufgaben Österreichern\ngeben."
  | .bannmeile => "Verboten: Dort darf dann\nkeine Versammlung statt-\nfinden (gemessen ab der\nAußengrenze des Gebäudes).\nDie Behörde löst sie auf."
  | .schutzbereich => "Verboten: ohne Festlegung\n50 m um die andere,\nhöchstens 150 m."
  | .schutzOffen => "Offen: Bei der Behörde\nden Schutzbereich und die\nSitzungszeiten erfragen."
  | .drittstaat => "Offen: Neben Strafgesetzen,\nSicherheit und öffentlichem\nWohl kann sie untersagt wer-\nden, wenn sie Völkerrecht,\ndemokratischen Grundwerten\nu. a. oder außenpolitischen\nInteressen zuwiderläuft. Mit\nfremden Vertretern entscheidet\ndie Bundesregierung."
  | .behoerdePrueft => "Offen: Untersagt wird bei\nstrafgesetzwidrigem Zweck oder\nGefahr für Sicherheit oder\nWohl, nur als letztes Mittel.\n§ 13 nennt auch Gesetzes-\nverstöße; ein bloßer Anzeige-\nmangel genügt laut Recht-\nsprechung nicht. Ohne Frist."
  | .verlassen => "Alle müssen sofort\ngehen, auch Zuschauer.\nSonst Zwang und Strafe.\nBeschwerde gegen die\nAuflösung ans\nVerwaltungsgericht:\n6 Wochen ab Kenntnis."
  | .gerichtStrafe => "Verboten: Waffe und\nverhülltes Gesicht\nzusammen straft das\nGericht, bis 6 Monate\nHaft oder 360 Tages-\nsätze, wiederholt\nbis 1 Jahr."
  | .waffe => "Waffen und solche\nDinge sind bei anzeige-\npflichtigen Versamm-\nlungen verboten: ohne\nkommen. Strafe bis\n720 Euro oder 6 Wochen\nArrest."
  | .vermummt => "Vermummung ist\nverboten, bis 720 Euro\noder 6 Wochen Arrest.\nDie Behörde kann davon\nabsehen, wenn keine\nGefahr droht. Das wissen\nSie vorher nicht:\nunverhüllt kommen."
  | .teilnehmen => "Von Waffen- und\nVermummungsverbot sind\nSie nicht betroffen.\nFolgen Sie Anordnungen\nder Polizei und der\nLeitung."

def Blatt.kennung : Blatt → String
  | .teilnehmer => "a-teilnehmer" | .keineVersammlung => "a-keine" | .gaeste => "a-gaeste" | .wahlbesprechung => "a-wahl" | .brauchtum => "a-brauch" | .weiterFrist => "a-weiter"
  | .woche => "f-woche" | .zuSpaetWoche => "f-zuwoche" | .anzeigen => "f-anzeigen" | .spontan => "f-spontan" | .zuSpaet => "f-zuspaet"
  | .bescheid => "v-bescheid" | .weiterOrt => "v-weiter" | .auslaender => "v-auslaender" | .unionsbuerger => "v-eu" | .bannmeile => "v-bann" | .schutzbereich => "v-schutz" | .schutzOffen => "v-offen" | .drittstaat => "v-dritt" | .behoerdePrueft => "v-prueft"
  | .verlassen => "w-verlassen" | .gerichtStrafe => "w-gericht" | .waffe => "w-waffe" | .vermummt => "w-vermummt" | .teilnehmen => "w-teilnehmen"

def Blatt.norm : Blatt → String
  | .teilnehmer | .keineVersammlung | .gaeste | .weiterFrist | .woche | .zuSpaetWoche | .anzeigen | .spontan | .zuSpaet => nor2
  | .wahlbesprechung => nor4
  | .brauchtum => nor5
  | .bescheid => nor18
  | .weiterOrt => nor7
  | .auslaender | .unionsbuerger => nor8
  | .bannmeile => nor7
  | .schutzbereich | .schutzOffen => nor7a
  | .behoerdePrueft | .drittstaat => nor6
  | .verlassen => nor14
  | .vermummt => nor9
  | .gerichtStrafe => nor19a
  | .waffe | .teilnehmen => nor9a

def Blatt.url : Blatt → String
  | .teilnehmer | .keineVersammlung | .gaeste | .wahlbesprechung | .brauchtum | .weiterFrist => urlPflicht
  | .woche | .zuSpaetWoche | .anzeigen | .spontan | .zuSpaet => urlFrist
  | .bescheid => urlBeschwerde
  | .weiterOrt => urlParagraph7
  | .auslaender | .unionsbuerger => urlParagraph8
  | .bannmeile => urlParagraph7
  | .schutzbereich | .schutzOffen => urlParagraph7a
  | .behoerdePrueft | .drittstaat => urlUntersagung
  | .verlassen => urlAufloesung
  | .vermummt => urlVermummung
  | .gerichtStrafe => urlGericht
  | .waffe | .teilnehmen => urlWaffe

def Blatt.kasten (b : Blatt) : Kasten := ⟨b.kennung, b.text, .ende, b.norm, b.url⟩

def anmeldenDiagramm : Diagramm := zeichnen "Demonstration: anzeigen?" Blatt.kasten anmeldenBaum
def fristDiagramm : Diagramm := zeichnen "Demonstration: bis wann anzeigen?" Blatt.kasten fristBaum
def verbotDiagramm : Diagramm := zeichnen "Demonstration: Verbot und Leitung" Blatt.kasten verbotBaum
def ortDiagramm : Diagramm := zeichnen "Demonstration: Ort und Zeit" Blatt.kasten ortBaum
def waehrendDiagramm : Diagramm := zeichnen "Demonstration: dabei sein" Blatt.kasten waehrendBaum

/-! ## Vergleich mit den Modellen -/

/-- Alles ‚nein‘. -/
def leer : Lage := ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩

/-- Die Lage zu einer Einordnung und den Ausnahmen der §§ 4 und 5. -/
def lageZu (e : Einordnung) (v : Veranstaltungsart) : Lage :=
  { leer with
    veranstalter := .ja
    versammlung := .ofBool (decide (e ≠ .keineVersammlung))
    geladen := .ofBool (decide (e = .versammlungGeladeneGaeste))
    wahlbesprechung := .ofBool (v.wahlbesprechung && v.zurZeitAusgeschriebenerWahlen && !v.unterFreiemHimmel)
    brauchtum := .ofBool (v.festUmzugKultus && v.hergebrachteArt) }

/-- **Satz (§§ 2, 4, 5):** Bild 1 führt zum Fristenbild genau dann, wenn das Modell die Anzeigepflicht bejaht; für alle Einordnungen und Arten. -/
theorem anzeige_wie_modell (e : Einordnung) (v : Veranstaltungsart) :
    auswerten (lageZu e v) anmeldenBaum = .weiterFrist ↔ pflicht e v = .anzeigepflichtig := by
  obtain ⟨a, b, c, d, f⟩ := v
  cases e <;> cases a <;> cases b <;> cases c <;> cases d <;> cases f <;> decide

/-- **Satz:** Ohne ein ausdrückliches ‚ja‘ zu einer Ausnahme und ohne ein ausdrückliches ‚nein‘ zu Veranstalter und Versammlung
    führt Bild 1 zum Fristenbild; ‚unklar‘ führt nie zu ‚keine Anzeige‘. -/
theorem anmelden_unklar_nie_frei (l : Lage) (h0 : l.veranstalter ≠ .nein) (h : l.versammlung ≠ .nein) (h1 : l.geladen ≠ .ja)
    (h2 : l.wahlbesprechung ≠ .ja) (h3 : l.brauchtum ≠ .ja) : auswerten l anmeldenBaum = .weiterFrist := by
  cases e0 : l.veranstalter <;> cases e : l.versammlung <;> cases e1 : l.geladen <;> cases e2 : l.wahlbesprechung <;> cases e3 : l.brauchtum <;>
    simp_all [anmeldenBaum, wahlBaum, brauchtumBaum, jn, auswerten, drei, stelle]

/-- Die Lage aus den Stunden zwischen Einlangen und Beginn. -/
def lageStunden (stunden : Nat) (fremde : Bool) : Lage :=
  { leer with fremdeStaaten := .ofBool fremde, wocheZeit := .ofBool (decide (168 ≤ stunden)), zeit48 := .ofBool (decide (48 ≤ stunden)) }

def anzeigeZu (einlangen beginn : Nat) : Anzeige.Anzeige := ⟨einlangen, beginn, true, true, true, true⟩

/-- **Satz (§ 2 Abs 1 und 1a):** Für alle Zeitpunkte: Bild 2 endet bei ‚anzeigen‘ genau dann, wenn das Modell die Anzeige rechtzeitig nennt,
    mit und ohne Vertreter fremder Staaten. -/
theorem frist_wie_modell (ein beginn : Nat) (h : ein ≤ beginn) (f : Bool) :
    (auswerten (lageStunden ((beginn - ein) / 60) f) fristBaum = .anzeigen ∨
      auswerten (lageStunden ((beginn - ein) / 60) f) fristBaum = .woche) ↔ rechtzeitig f (anzeigeZu ein beginn) = true := by
  cases f
  · by_cases h48 : 48 ≤ (beginn - ein) / 60
    · have : ein + 48 * 60 ≤ beginn := by omega
      simp [fristBaum, stundenBaum, wocheBaum, jn, auswerten, drei, stelle, lageStunden, leer, Wertung.ofBool, h48,
        rechtzeitig, fristStunden, anzeigeZu, this]
    · have : ¬ ein + 48 * 60 ≤ beginn := by omega
      simp [fristBaum, stundenBaum, wocheBaum, jn, auswerten, drei, stelle, lageStunden, leer, Wertung.ofBool, h48,
        rechtzeitig, fristStunden, anzeigeZu, this]
  · by_cases h168 : 168 ≤ (beginn - ein) / 60
    · have : ein + 168 * 60 ≤ beginn := by omega
      simp [fristBaum, stundenBaum, wocheBaum, jn, auswerten, drei, stelle, lageStunden, leer, Wertung.ofBool, h168,
        rechtzeitig, fristStunden, anzeigeZu, this]
    · have : ¬ ein + 168 * 60 ≤ beginn := by omega
      simp [fristBaum, stundenBaum, wocheBaum, jn, auswerten, drei, stelle, lageStunden, leer, Wertung.ofBool, h168,
        rechtzeitig, fristStunden, anzeigeZu, this]

/-- **Satz:** Wer unter 48 Stunden spontan ist oder es nicht weiß, liest ‚offen‘, nie ‚zu spät‘. -/
theorem spontan_nie_frei (l : Lage) (hf : l.fremdeStaaten = .nein) (h48 : l.zeit48 ≠ .ja) (hs : l.spontan ≠ .nein) :
    auswerten l fristBaum = .spontan := by
  cases h1 : l.zeit48 <;> cases h2 : l.spontan <;> simp_all [fristBaum, stundenBaum, jn, auswerten, drei, stelle]

/-- **Satz (§§ 7, 7a):** Für jede Tagung, Entfernung und jeden Abstand endet Bild 4 bei ‚Verboten‘ genau dann, wenn das Modell das Verbot bejaht. -/
theorem ort_wie_modell (frei gleichzeitig : Bool) (entfernung abstand zeit : Nat) (t : Tagung) (festlegung : Option Nat) (rechtm : Wertung) :
    (auswerten { leer with parlament := verbotNachParagraph7 frei entfernung t zeit } ortBaum = .bannmeile ↔
      verbotNachParagraph7 frei entfernung t zeit = .ja) ∧
    (auswerten { leer with andere := verbotNachParagraph7a gleichzeitig abstand festlegung rechtm } ortBaum = .schutzbereich ↔
      verbotNachParagraph7a gleichzeitig abstand festlegung rechtm = .ja) := by
  constructor
  · generalize verbotNachParagraph7 frei entfernung t zeit = w
    cases w <;> decide
  · generalize verbotNachParagraph7a gleichzeitig abstand festlegung rechtm = w
    cases w <;> decide

/-- **Satz (§ 8):** Für jede Staatsangehörigkeit und jede Antwort zu den öffentlichen Angelegenheiten endet Bild 3 bei ‚nicht zulässig‘ genau dann,
    wenn das Modell das Verbot bejaht, und bei ‚weiter‘ genau dann, wenn es verneint. -/
theorem ausland_wie_modell (s : Staatsangehoerigkeit) (w : Wertung) :
    let l : Lage := { leer with
      auslaender := Wertung.und (.ofBool (decide (s ≠ .oesterreich))) w, unionsbuerger := .ofBool (decide (s = .unionsbuerger)) }
    (auswerten l verbotBaum = .auslaender ↔ verbotNachParagraph8 s .leiter w = .ja) ∧
    (auswerten l verbotBaum = .weiterOrt ↔ verbotNachParagraph8 s .leiter w = .nein) := by
  cases s <;> cases w <;> decide

/-- **Satz (§§ 9, 9a, 19a):** ‚Gericht‘, wenn das Modell die Gerichtsstrafe bejaht, und nie, wenn es sie verneint; ‚nicht betroffen‘ genau bei
    verneinter Waffe und Vermummung. -/
theorem waehrend_wie_modell (waffe vermummt : Wertung) :
    let l : Lage := { leer with waffe := waffe, vermummt := vermummt }
    (strafbarNachParagraph19a vermummt waffe = .ja → auswerten l waehrendBaum = .gerichtStrafe) ∧
    (auswerten l waehrendBaum = .gerichtStrafe → strafbarNachParagraph19a vermummt waffe ≠ .nein) ∧
    (auswerten l waehrendBaum = .teilnehmen ↔ waffe = .nein ∧ vermummt = .nein) := by
  cases waffe <;> cases vermummt <;> decide

/-- **Beispiele:** die Zahlen der Kästen: Umkreise, Strafrahmen, Beschwerdefristen; Verstoß und Waffe im Modell. -/
theorem zahlen_beispiele :
    imUmkreis 300 = true ∧ imUmkreis 301 = false ∧ verbotNachParagraph7a true 50 none .ja = .ja ∧
    verbotNachParagraph7a true 51 none .ja = .nein ∧ festlegungZulaessig 150 = true ∧ festlegungZulaessig 151 = false ∧
    verbotNachParagraph8 .drittstaat .teilnehmer .ja = .nein ∧
    (paragraph19a false).erlaubtFreiheitsstrafe 6 = true ∧ (paragraph19a false).erlaubtFreiheitsstrafe 7 = false ∧
    (paragraph19a true).erlaubtFreiheitsstrafe 12 = true ∧ (paragraph19a false).erlaubtGeldstrafe 360 = true ∧
    verbotNachParagraph9a .anzeigepflichtig true .nein = .ja ∧ paragraph19 = ⟨72000, 42⟩ ∧
    vermummungFolge { verhuellt := true, umWiedererkennungZuVerhindern := .ja } .nein = .verstossAbsehenMoeglich ∧
    verlassenspflicht true .beobachter = true ∧
    VwGVG.Beschwerde.beschwerdefristWochen .bescheid = 4 ∧ VwGVG.Beschwerde.beschwerdefristWochen .zwangsgewalt = 6 := by decide

/-- **Satz:** ‚Nicht betroffen‘ erscheint in Bild 5 nur, wenn Auflösung, Waffe und Vermummung verneint sind. -/
theorem teilnehmen_nur_sicher (l : Lage) (h : auswerten l waehrendBaum = .teilnehmen) :
    l.aufgeloest = .nein ∧ l.waffe = .nein ∧ l.vermummt = .nein := by
  cases h1 : l.aufgeloest <;> cases h2 : l.waffe <;> cases h3 : l.vermummt <;>
    simp [waehrendBaum, waffeBaum, jn, auswerten, drei, stelle, h1, h2, h3] at h ⊢

def bilder : List (Baum Lage Blatt) := [anmeldenBaum, fristBaum, verbotBaum, ortBaum, waehrendBaum]

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem jedes_blatt :
    ([(anmeldenBaum, leer), (anmeldenBaum, { leer with veranstalter := .ja }), (anmeldenBaum, { leer with veranstalter := .ja, versammlung := .ja, geladen := .ja }),
      (anmeldenBaum, { leer with veranstalter := .ja, versammlung := .ja, wahlbesprechung := .ja }),
      (anmeldenBaum, { leer with veranstalter := .ja, versammlung := .ja, brauchtum := .ja }), (anmeldenBaum, { leer with veranstalter := .ja, versammlung := .ja }),
      (fristBaum, { leer with fremdeStaaten := .ja, wocheZeit := .ja }), (fristBaum, { leer with fremdeStaaten := .ja }), (fristBaum, { leer with zeit48 := .ja }),
      (fristBaum, { leer with spontan := .ja }), (fristBaum, leer),
      (verbotBaum, { leer with bescheid := .ja }), (verbotBaum, { leer with auslaender := .ja }), (verbotBaum, { leer with auslaender := .ja, unionsbuerger := .ja }),
      (verbotBaum, leer), (ortBaum, { leer with parlament := .ja }), (ortBaum, { leer with andere := .ja }), (ortBaum, { leer with parlament := .offen }), (ortBaum, { leer with drittstaat := .ja }), (ortBaum, leer),
      (waehrendBaum, { leer with aufgeloest := .ja }), (waehrendBaum, { leer with waffe := .ja, vermummt := .ja }), (waehrendBaum, { leer with waffe := .ja }),
      (waehrendBaum, { leer with vermummt := .ja }), (waehrendBaum, leer)]).map (fun x => auswerten x.2 x.1) =
    [.teilnehmer, .keineVersammlung, .gaeste, .wahlbesprechung, .brauchtum, .weiterFrist, .woche, .zuSpaetWoche, .anzeigen, .spontan, .zuSpaet,
      .bescheid, .auslaender, .unionsbuerger, .weiterOrt, .bannmeile, .schutzbereich, .schutzOffen, .drittstaat, .behoerdePrueft, .verlassen, .gerichtStrafe, .waffe, .vermummt, .teilnehmen] := by
  decide

/-- **Satz:** Die Bilder sind wohlgeformt, alle Kästen verlinkt, und sie beginnen bei der ersten Frage. -/
theorem wohlgeformt :
    anmeldenDiagramm.Wohlgeformt ∧ fristDiagramm.Wohlgeformt ∧ verbotDiagramm.Wohlgeformt ∧ ortDiagramm.Wohlgeformt ∧ waehrendDiagramm.Wohlgeformt ∧
    alleKnotenVerlinkt anmeldenDiagramm = true ∧ alleKnotenVerlinkt fristDiagramm = true ∧ alleKnotenVerlinkt verbotDiagramm = true ∧ alleKnotenVerlinkt ortDiagramm = true ∧ alleKnotenVerlinkt waehrendDiagramm = true ∧
    [anmeldenDiagramm, fristDiagramm, verbotDiagramm, ortDiagramm, waehrendDiagramm].map (fun d => (d.knoten.filter fun k => decide (k.art = .anfang)).map (·.id)) =
      [["veranstalter"], ["fremde"], ["bescheid"], ["parlament"], ["aufgeloest"]] ∧
    offeneGezeichnet Blatt.kasten bilder = true := by
  decide +kernel

end AustrianLawLean.VersG.DiagrammDemonstration
