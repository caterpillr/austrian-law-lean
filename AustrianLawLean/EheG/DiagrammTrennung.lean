import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.EheG.Scheidung
import AustrianLawLean.EheG.Aufteilung
import AustrianLawLean.EheG.UnterhaltGrundsatz
import AustrianLawLean.EheG.Verschuldensausspruch

/-!
# Entscheidungsbaum Trennung und Scheidung (§§ 49, 55, 55a, 57, 60, 61, 66 bis 69b, 81, 82, 91, 95 und 98 EheG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Ehegesetz (EheG, Gesetzesnummer `10001871`): § 49 (`NOR12041166`), § 55 (`NOR12024794`), § 55a (`NOR40146894`), § 56 (`NOR12024796`), § 57 (`NOR40013413`), § 61 (`NOR40192570`), § 66 (`NOR12024806`), § 68 (`NOR12041167`), § 68a (`NOR12041168`), § 69 (`NOR40192571`), § 81 (`NOR12024822`), § 82 (`NOR40108870`), § 95 (`NOR12024836`), § 98 (`NOR40108873`).

Fassung: RIS, Stand 30. Dezember 2026, CC BY 4.0. Außerstreitgesetz (AußStrG, Gesetzesnummer `20003047`): § 46 (`NOR40124991`), § 95 (`NOR40254139`).

Fassung: RIS, Stand 30. Dezember 2026, CC BY 4.0. Zivilprozessordnung (ZPO, Gesetzesnummer `10001699`): § 464 (`NOR12039811`).

Fassung: RIS, Stand 30. Dezember 2026, CC BY 4.0. Eingetragene Partnerschaft-Gesetz (EPG, Gesetzesnummer `20006586`): § 38 (`NOR40112739`).

Fassung: RIS, Stand 30. Dezember 2026, CC BY 4.0. Exekutionsordnung (EO, Gesetzesnummer `10001700`): § 382b (`NOR40233896`).

Fassung: RIS, Stand 30. Dezember 2026, CC BY 4.0. Sicherheitspolizeigesetz (SPG, Gesetzesnummer `10005792`): § 38a (`NOR40235793`).

Zehn Bilder: (1) Was ist jetzt wichtig? (2) Ehe: Wo stehen Sie? (3) Einvernehmliche Scheidung (4) Strittige Scheidung: Gründe und Fristen (5) Aufteilung: die Jahresfrist (6) Was wird geteilt? (7) Unterhalt: wie wurde geschieden? (8) Die Schuld im Urteil (9) Unterhalt wegen Kind oder Haushalt (10) Sie sind geklagt.

## Befunde

* **Gewalt steht zuerst (Bild 1):** Der Schutz vor Gewalt wird vor jeder anderen Frage gezeigt; die Fristen laufen daneben weiter.
* **Geklagte Person (Bild 10):** Ohne Antrag im Verfahren gibt es keinen Ausspruch nach § 60 Abs 3 oder § 61 Abs 3 (`ehegMitschuldOhneAntragNie`).
* **Verschulden und Billigkeit bleiben offen:** Ob eine Eheverfehlung schwer war und was billig ist, entscheidet das Gericht.

## Annahmen

* Bild 4 fragt nur nach §§ 49 und 55; die anderen Scheidungsgründe (§§ 50 bis 52) sind nur erwähnt.
* Die Elternberatung ist nach § 95 Abs 1a AußStrG zu bescheinigen, die allgemeine Beratung (§ 95 Abs 1 AußStrG) ist keine Voraussetzung; das Modell `einvernehmlicheScheidung` rechnet beide nicht, das Bild rät zur allgemeinen Beratung vorsorglich.

## Rechtsprechung

* OGH 1 Ob 536/92 (Volltext gelesen, Verfahrensverlauf und Begründung zur Jahresfrist): Vergleichsgespräche können die Frist hemmen; nach ihrem Scheitern ist ohne unnötigen Aufschub zu beantragen. Im Anlassfall war nur das Verschulden angefochten; der Scheidungsausspruch wurde mit Ablauf der Berufungsfrist rechtskräftig.
* OGH 1 Ob 262/15h (Volltext gelesen, Teile zur Wertsteigerung): Wird für eine eingebrachte Liegenschaft während der Ehe ein Kredit aus ehelichen Mitteln getilgt oder wird sie aus solchen Mitteln umgebaut, ist die Wertsteigerung aufzuteilen (RS0130671).
* OGH 6 Ob 89/24t (Volltext gelesen): Außergewöhnliche Zuwendungen in einer Lebensgemeinschaft (etwa für ein Haus), erkennbar in der Erwartung ihres Fortbestands, sind bei Zweckverfehlung rückforderbar, soweit noch ein Nutzen bleibt (RS0033921).

## Nicht modelliert

* Eingetragene Partnerschaft und Lebensgemeinschaft über den Hinweis hinaus, Aufhebung und Nichtigkeit, Unterhalt während der Ehe (§ 94 ABGB), Höhe der Aufteilung und des Unterhalts.

Mutation: siehe Bericht. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum zu Trennung und Scheidung (EheG) | `trennung_einig_wie_modell`, `trennung_teilung_wie_modell`, `trennung_frist_wie_modell`, `trennung_beklagt_wie_modell`, `trennung_verlinkt`

namespace AustrianLawLean.EheG.DiagrammTrennung

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.EheG.Scheidung
open AustrianLawLean.EheG.Aufteilung
open AustrianLawLean.EheG.UnterhaltGrundsatz

def lSc (n : Lean.Name) : String := docs `AustrianLawLean.EheG.Scheidung (`AustrianLawLean.EheG.Scheidung ++ n)
def lAu (n : Lean.Name) : String := docs `AustrianLawLean.EheG.Aufteilung (`AustrianLawLean.EheG.Aufteilung ++ n)
def lUn (n : Lean.Name) : String := docs `AustrianLawLean.EheG.UnterhaltGrundsatz (`AustrianLawLean.EheG.UnterhaltGrundsatz ++ n)
def lEig : String := docs `AustrianLawLean.EheG.DiagrammTrennung `AustrianLawLean.EheG.DiagrammTrennung.startBaum

/-! ## Erstes Bild: Was ist jetzt wichtig? -/

inductive Art where
  | ehe
  | partnerschaft
  | lebensgemeinschaft
  | unklar
  deriving DecidableEq, Repr

structure LageS where
  gewalt : Wertung
  art : Art

structure LageE2 where
  beschluss : Wertung
  rechtskraft : Wertung
  geklagt : Wertung
  einig : Wertung

inductive BlattS where
  | gewalt
  | partnerschaft
  | ohneEhe
  | ehe
  | offen
  deriving DecidableEq, Repr

def artFrage : Frage LageS :=
  { id := "art", text := "Verheiratet,\nverpartnert oder\nnur zusammen?", zahl := 4
    antwort := fun i => if i = 0 then "verheiratet" else if i = 1 then "eingetragene\nPartnerschaft" else if i = 2 then "weder noch" else "weiß nicht"
    wert := fun l => match l.art with | .ehe => 0 | .partnerschaft => 1 | .lebensgemeinschaft => 2 | .unklar => 3
    nor := "NOR12024794", url := lEig }

def startBaum : Baum LageS BlattS :=
  .fragen3 "gew" "Bedroht, verletzt,\nverfolgt oder\nseelisch gequält?" LageS.gewalt "NOR40233896" lEig
    (.blatt .gewalt)
    (.frage artFrage fun i =>
      match i with
      | ⟨0, _⟩ => .blatt .ehe
      | ⟨1, _⟩ => .blatt .partnerschaft
      | ⟨2, _⟩ => .blatt .ohneEhe
      | ⟨_, _⟩ => .blatt .offen)
    (.blatt .gewalt)

def BlattS.kasten : BlattS → Kasten
  | .gewalt => ⟨"s-gewalt", "Polizei 133. Beim\nGericht einstweilige\nVerfügung. Fristen\nlaufen weiter: dann\nab Frage 2.", .ende, "NOR40233896", lEig⟩
  | .partnerschaft => ⟨"s-part", "Eigene Regeln, oft\nähnlich. Urteil oder\nBeschluss: Frist läuft.\nTeilen: 1 Jahr ab\nRechtskraft.", .ende, "NOR40112739", lEig⟩
  | .ohneEhe => ⟨"s-ohne", "Keine Aufteilung wie\nin der Ehe. Große\nZahlungen für Haus\noder Wohnung kann man\nmanchmal zurück-\nverlangen: bald\nberaten.", .ende, "NOR12024822", lAu `aufteilbar⟩
  | .ehe => ⟨"s-ehe", "Weiter mit\nBild 2.", .ende, "NOR12024794", lEig⟩
  | .offen => ⟨"s-offen", "Offen: beraten\nlassen, nichts\nunterschreiben.", .ende, "NOR40254139", lEig⟩

/-! ## Zweites Bild: Ehe, wo stehen Sie? -/

inductive BlattW where
  | frist
  | rechtskraeftig
  | geklagt
  | einig
  | strittig
  | offen
  deriving DecidableEq, Repr

def standBaum : Baum LageE2 BlattW :=
  .fragen2 "besch" "Schon Urteil oder\nBeschluss zur\nScheidung bekommen?" LageE2.beschluss "NOR40124991" lEig .offen
    (.fragen3 "rks" "Ist die Scheidung\nschon rechtskräftig?" LageE2.rechtskraft "NOR40124991" lEig
      (.blatt .rechtskraeftig) (.blatt .frist) (.blatt .frist))
    (.fragen2 "gkl" "Hat der andere\nschon eine Klage\neingebracht?" LageE2.geklagt "NOR40192570" lEig .offen
      (.blatt .geklagt)
      (.fragen3 "einig" "Wollen beide die\nScheidung, einig in\nallem?" LageE2.einig "NOR40146894" (lSc `einvernehmlicheScheidung)
        (.blatt .einig) (.blatt .strittig) (.blatt .offen)))

def BlattW.kasten : BlattW → Kasten
  | .frist => ⟨"w-frist", "Frist kann laufen:\nRekurs 14 Tage,\nBerufung 4 Wochen ab\nZustellung. Sofort\nberaten.", .ende, "NOR12039811", lAu `jahresEnde95⟩
  | .rechtskraeftig => ⟨"w-rk", "Weiter: Bild 5\n(Teilen) und Bild 7\n(Unterhalt).", .ende, "NOR12024836", lAu `jahresEnde95⟩
  | .geklagt => ⟨"w-klg", "Weiter mit Bild 10.\nSofort beraten.", .ende, "NOR40192570", lEig⟩
  | .einig => ⟨"w-einig", "Weiter mit\nBild 3.", .ende, "NOR40146894", lSc `einvernehmlicheScheidung⟩
  | .strittig => ⟨"w-strit", "Weiter mit\nBild 4.", .ende, "NOR12041166", lSc `verschuldensgrund⟩
  | .offen => ⟨"w-offen", "Offen: beraten\nlassen, nichts\nunterschreiben.", .ende, "NOR40254139", lEig⟩

/-! ## Drittes Bild: einvernehmliche Scheidung -/

inductive Kinder where
  | keine
  | beraten
  | nichtBeraten
  | unklar
  deriving DecidableEq, Repr

structure LageE where
  halbesJahr : Wertung
  beraten : Wertung
  kinder : Kinder
  vereinbarung : Wertung

inductive BlattE where
  | zuFrueh
  | beratung
  | elternberatung
  | antrag
  | vereinbarung
  | offen
  deriving DecidableEq, Repr

def kinderFrage : Frage LageE :=
  { id := "kind", text := "Kinder unter 18\nund Elternberatung\nschon gemacht?", zahl := 4
    antwort := fun i => if i = 0 then "keine Kinder" else if i = 1 then "Kinder,\nberaten" else if i = 2 then "Kinder,\nnicht beraten" else "weiß nicht"
    wert := fun l => match l.kinder with | .keine => 0 | .beraten => 1 | .nichtBeraten => 2 | .unklar => 3
    nor := "NOR40254139", url := lEig }

def vereinbarungsFrage : Baum LageE BlattE :=
  .fragen2 "ver" "Alles schriftlich\ngeregelt: Kinder,\nUnterhalt, Vermögen?" LageE.vereinbarung "NOR40146894" (lSc `regelungVollstaendig) .offen
    (.blatt .antrag) (.blatt .vereinbarung)

def einigBaum : Baum LageE BlattE :=
  .fragen2 "halb" "Seit 6 Monaten keine\nLebensgemeinschaft\n(auch in einer\nWohnung möglich)?" LageE.halbesJahr "NOR40146894" (lSc `einvernehmlicheScheidung) .offen
    (.fragen3 "ber" "Über alle Folgen\nberaten (auch\nPension, Kredite)?" LageE.beraten "NOR40254139" lEig
      (.frage kinderFrage fun i =>
        match i with
        | ⟨0, _⟩ => vereinbarungsFrage
        | ⟨1, _⟩ => vereinbarungsFrage
        | ⟨2, _⟩ => .blatt .elternberatung
        | ⟨_, _⟩ => .blatt .offen)
      (.blatt .beratung) (.blatt .offen))
    (.blatt .zuFrueh)

def BlattE.kasten : BlattE → Kasten
  | .zuFrueh => ⟨"e-frueh", "Noch zu früh. Eine\nKlagefrist kann aber\nlaufen: Bild 4.", .ende, "NOR40146894", lSc `einvernehmlicheScheidung⟩
  | .beratung => ⟨"e-ber", "Erst beraten: Was\nSie unterschreiben,\nbindet.", .ende, "NOR40254139", lEig⟩
  | .elternberatung => ⟨"e-elt", "Vor der Verein-\nbarung Elternberatung\nmit Bestätigung.", .ende, "NOR40254139", lEig⟩
  | .antrag => ⟨"e-ant", "Gemeinsam beim\nGericht beantragen.\nBis zur Rechtskraft\nzurücknehmbar.", .ende, "NOR40146894", lSc `einvernehmlicheScheidung⟩
  | .vereinbarung => ⟨"e-ver", "Nur mit Vereinbarung\noder Entscheidung. Sie\nkann auch bei Gericht\ngeschlossen werden.\nNichts vorschnell\nunterschreiben.", .ende, "NOR40146894", lSc `regelungVollstaendig⟩
  | .offen => ⟨"e-offen", "Offen: beraten.", .ende, "NOR40254139", lEig⟩

/-! ## Viertes Bild: strittige Scheidung -/

inductive Dauer55 where
  | sechs
  | drei
  | darunter
  | unklar
  deriving DecidableEq, Repr

structure LageT where
  verfehlung : Wertung
  verziehen : Wertung
  /-- Mehr als 10 Jahre her, oder seit mehr als 6 Monaten bekannt und noch im selben Haushalt? -/
  alt : Wertung
  /-- Vom schuldigen Teil vor mehr als 6 Monaten aufgefordert, zurückzukommen oder zu klagen? -/
  aufforderung : Wertung
  getrennt : Dauer55

inductive BlattT where
  | klage49
  | sechs
  | drei
  | derzeit
  | offen
  deriving DecidableEq, Repr

def dauerFrage : Frage LageT :=
  { id := "dauer", text := "Getrennter\nHaushalt seit?", zahl := 4
    antwort := fun i => if i = 0 then "6 Jahre+" else if i = 1 then "3–6" else if i = 2 then "kürzer" else "weiß nicht"
    wert := fun l => match l.getrennt with | .sechs => 0 | .drei => 1 | .darunter => 2 | .unklar => 3
    nor := "NOR12024794", url := lSc `zerruettung }

def zerrBaum : Baum LageT BlattT :=
  .frage dauerFrage fun i =>
    match i with
    | ⟨0, _⟩ => .blatt .sechs
    | ⟨1, _⟩ => .blatt .drei
    | ⟨2, _⟩ => .blatt .derzeit
    | ⟨_, _⟩ => .blatt .offen

def strittigBaum : Baum LageT BlattT :=
  .fragen2 "verf" "Schwere Eheverfehlung\ndes anderen (Gewalt,\nEhebruch)?" LageT.verfehlung "NOR12041166" (lSc `verschuldensgrund) .offen
    (.fragen2 "verz" "Verziehen oder nicht\nals zerstörend\nempfunden?" LageT.verziehen "NOR12024796" lEig .offen
      zerrBaum
      (.fragen3 "alt" "Über 10 Jahre her,\noder über 6 Monate\nbekannt und Sie\nleben zusammen?" LageT.alt "NOR40013413" (lSc `verschuldensklageZulaessig)
        zerrBaum
        (.fragen3 "auf" "Vor über 6 Monaten\nvom anderen auf-\ngefordert: komm\nzurück oder klag?" LageT.aufforderung "NOR40013413" (lSc `verschuldensklageZulaessig)
          zerrBaum (.blatt .klage49) (.blatt .offen))
        (.blatt .offen)))
    zerrBaum

def BlattT.kasten : BlattT → Kasten
  | .klage49 => ⟨"t-klage", "Verschuldensklage\nmöglich: 6 Monate ab\nKenntnis. Ruht bei\nTrennung, nach einer\nAufforderung nicht.", .ende, "NOR40013413", lSc `verschuldensklageZulaessig⟩
  | .sechs => ⟨"t-sechs", "Zerrüttung: Nach\n6 Jahren wird\ngeschieden. Geklagt?\nBild 10.", .ende, "NOR12024794", lSc `zerruettung_sechs_jahre_immer⟩
  | .drei => ⟨"t-drei", "Klage wegen Zerrüt-\ntung. Härte zählt nur,\nwenn die klagende\nPerson hauptsächlich\nschuld ist.", .ende, "NOR12024794", lSc `zerruettung⟩
  | .derzeit => ⟨"t-der", "Derzeit keine\nZerrüttungsklage.\nBeraten lassen.", .ende, "NOR12024794", lSc `zerruettung_vor_drei_jahren_nie⟩
  | .offen => ⟨"t-offen", "Offen: sofort\nberaten, Frist\nkann laufen.", .ende, "NOR40013413", lSc `verschuldensklageZulaessig⟩

/-! ## Fünftes Bild: die Jahresfrist der Aufteilung -/

structure LageF where
  rechtskraft : Wertung
  imJahr : Wertung
  geltend : Wertung

inductive BlattF where
  | noch
  | jetzt
  | geltend
  | erloschen
  | offen
  deriving DecidableEq, Repr

def fristBaum : Baum LageF BlattF :=
  .fragen3 "rk" "Ist die Scheidung\nrechtskräftig? Streit\nnur um die Schuld\nzählt nicht." LageF.rechtskraft "NOR12024836" (lAu `jahresEnde95)
    (.fragen3 "jahr" "Seit der Rechtskraft\nhöchstens ein Jahr\nvergangen?" LageF.imJahr "NOR12024836" (lAu `inJahresfrist95)
      (.blatt .jetzt)
      (.fragen3 "gelt" "Wurde der Anspruch auf\nAufteilung innerhalb\ndieses Jahres anerkannt\noder beim Gericht\nbeantragt?" LageF.geltend "NOR12024836" (lAu `anspruchBleibt)
        (.blatt .geltend) (.blatt .erloschen) (.blatt .offen))
      (.blatt .offen))
    (.blatt .noch) (.blatt .offen)

def BlattF.kasten : BlattF → Kasten
  | .noch => ⟨"f-noch", "Die Jahresfrist beginnt\nmit der Rechtskraft der\nScheidung. Unterlagen\njetzt sammeln.", .ende, "NOR12024836", lAu `jahresEnde95⟩
  | .jetzt => ⟨"f-jetzt", "Jetzt: Vergleich oder\nAntrag bei Gericht, er\nmuss dort ankommen.\nKredite: Antrag in\nderselben Frist.", .ende, "NOR40108873", lAu `anspruchBleibt⟩
  | .geltend => ⟨"f-gelt", "Der Anspruch bleibt.\nDas Verfahren\nweiter betreiben.", .ende, "NOR12024836", lAu `anspruchBleibt⟩
  | .erloschen => ⟨"f-erl", "In der Regel erloschen.\nNur bei Hemmung (etwa\nVergleichsgespräche) noch\nmöglich: sofort beraten.", .ende, "NOR12024836", lAu `inJahresfrist95⟩
  | .offen => ⟨"f-offen", "Offen: Sofort beraten und\nden Antrag stellen.", .ende, "NOR12024836", lAu `inJahresfrist95⟩

/-! ## Sechstes Bild: Was wird geteilt? -/

inductive Sachart where
  | wohnung
  | hausrat
  | sonst
  | unklar
  deriving DecidableEq, Repr

structure LageG where
  /-- Nur persönlich oder für den Beruf benutzt? -/
  persoenlich : Wertung
  /-- Zu einem Unternehmen gehörend oder ein Anteil daran, der keine bloße Geldanlage ist? -/
  unternehmen : Wertung
  /-- Eingebracht, geerbt oder geschenkt? -/
  eigen : Wertung
  art : Sachart
  /-- Vereinbart, oder ist der Teil, dem sie nicht gehört, darauf angewiesen? -/
  braucht : Wertung
  /-- Hat ein gemeinsames Kind einen berücksichtigungswürdigen Bedarf an der Wohnung? -/
  kindBedarf : Wertung

inductive BlattG where
  | persoenlich
  | unternehmen
  | eigen
  | teilen
  | offen
  deriving DecidableEq, Repr

def sachFrage : Frage LageG :=
  { id := "art", text := "Was ist es?", zahl := 4
    antwort := fun i => if i = 0 then "Ehewohnung" else if i = 1 then "Hausrat" else if i = 2 then "anderes" else "weiß nicht"
    wert := fun l => match l.art with | .wohnung => 0 | .hausrat => 1 | .sonst => 2 | .unklar => 3
    nor := "NOR40108870", url := lAu `aufteilbar }

def teilBaum : Baum LageG BlattG :=
  .fragen2 "pers" "Nur persönlich oder\nfür den Beruf\nbenutzt?" LageG.persoenlich "NOR40108870" (lAu `aufteilbar) .offen
    (.blatt .persoenlich)
    (.fragen2 "unt" "Gehört es zu einem\nUnternehmen, oder ist\nes ein Anteil daran\n(keine Geldanlage)?" LageG.unternehmen "NOR40108870" (lAu `aufteilbar) .offen
      (.blatt .unternehmen)
      (.fragen2 "eigen" "In die Ehe mitgebracht,\ngeerbt oder von\nDritten geschenkt?" LageG.eigen "NOR40108870" (lAu `aufteilbar) .offen
        (.frage sachFrage fun i =>
          match i with
          | ⟨0, _⟩ => .fragen3 "wb" "Vereinbart, oder\nbraucht sie der, dem\nsie nicht gehört,\nzum Leben?" LageG.braucht "NOR40108870" (lAu `ausnahmeWohnung)
              (.blatt .teilen)
              (.fragen3 "wk" "Hat ein gemeinsames\nKind einen guten Grund,\ndort zu bleiben\n(Schule, Umfeld)?" LageG.kindBedarf "NOR40108870" (lAu `ausnahmeWohnung)
                (.blatt .teilen) (.blatt .eigen) (.blatt .offen))
              (.blatt .offen)
          | ⟨1, _⟩ => .fragen3 "hb" "Braucht ihn der,\ndem er nicht gehört,\nzum Leben?" LageG.braucht "NOR40108870" (lAu `ausnahmeWohnung)
              (.blatt .teilen) (.blatt .eigen) (.blatt .offen)
          | ⟨2, _⟩ => .blatt .eigen
          | ⟨_, _⟩ => .blatt .offen)
        (.blatt .teilen)))

def BlattG.kasten : BlattG → Kasten
  | .persoenlich => ⟨"g-pers", "Wird nicht geteilt.", .ende, "NOR40108870", lAu `aufteilbar⟩
  | .unternehmen => ⟨"g-unt", "Nicht selbst geteilt.\nGeld aus der Ehe, das\nin die Firma floss,\nkann als Wert zählen,\nohne den Betrieb zu\ngefährden. Beraten.", .ende, "NOR40108870", lAu `aufteilbar⟩
  | .eigen => ⟨"g-eig", "Die Sache selbst nicht.\nAber: Kreditraten oder\nUmbau während der Ehe\nkönnen als Wert\nzählen. Beraten.", .ende, "NOR40108870", lAu `aufteilbar⟩
  | .teilen => ⟨"g-teil", "Wird nach Billigkeit\ngeteilt, auch zusammen-\nhängende Schulden\nzählen.", .ende, "NOR12024822", lAu `aufteilbar⟩
  | .offen => ⟨"g-offen", "Offen: Beratung. Auch\neine frühere Verein-\nbarung prüfen.", .ende, "NOR40108870", lAu `aufteilbar⟩

/-! ## Siebtes Bild: Unterhalt, wie wurde geschieden? -/

inductive Schuld where
  | anderer
  | beide
  | keine
  | ich
  | unklar
  deriving DecidableEq, Repr

structure LageU where
  vereinbarung : Wertung
  einvernehmlich : Wertung
  /-- Nach Trennung (§ 55) geschieden, Sie waren geklagt und das Urteil nennt den anderen an der Zerrüttung schuld? -/
  ausspruch55 : Wertung
  schuld : Schuld

inductive BlattU where
  | vereinbarung
  | einvernehmlich
  | wie94
  | schuld
  | offen
  deriving DecidableEq, Repr

def unterhaltBaum : Baum LageU BlattU :=
  .fragen2 "ver" "Gibt es eine wirksame\nVereinbarung über\nden Unterhalt?" LageU.vereinbarung "NOR40146894" (lSc `regelungVollstaendig) .offen
    (.blatt .vereinbarung)
    (.fragen3 "einv" "Wurde die Ehe\neinvernehmlich\ngeschieden?" LageU.einvernehmlich "NOR40146894" (lSc `einvernehmlicheScheidung)
      (.blatt .einvernehmlich)
      (.fragen3 "a55" "Wurden Sie nach\nTrennung geklagt, und\ndas Urteil nennt den\nanderen als schuld?" LageU.ausspruch55 "NOR40192571" (lUn `pflichtiger)
        (.blatt .wie94) (.blatt .schuld) (.blatt .offen))
      (.blatt .offen))

def BlattU.kasten : BlattU → Kasten
  | .vereinbarung => ⟨"u-ver", "Es gilt die wirksame\nVereinbarung. Sitten-\nwidrig ist nichtig. Vor\nÄnderung beraten.", .ende, "NOR40146894", lSc `regelungVollstaendig⟩
  | .einvernehmlich => ⟨"u-69a", "Ohne wirksame Verein-\nbarung: Unterhalt nach\nBilligkeit. Dazu\nBild 9 (Kind, Haushalt).", .ende, "NOR40192571", lUn `pflichtiger⟩
  | .wie94 => ⟨"u-94", "Unterhalt wie in der\nEhe, samt Beiträgen zur\nKrankenversicherung.", .ende, "NOR40192571", lUn `pflichtiger⟩
  | .schuld => ⟨"u-weiter", "Weiter mit Bild 8\n(Schuld).", .ende, "NOR12024806", lUn `pflichtiger⟩
  | .offen => ⟨"u-offen", "Offen: beraten\nlassen. Nicht\nverzichten.", .ende, "NOR12024806", lUn `pflichtiger⟩

/-! ## Achtes Bild: die Schuld im Urteil -/

inductive BlattS7 where
  | schuldig66
  | billig68
  | ohne69
  | keiner
  | offen
  deriving DecidableEq, Repr

def schuldFrage : Frage LageU :=
  { id := "schuld", text := "Wen nennt das Urteil\nals schuldig?", zahl := 5
    antwort := fun i => if i = 0 then "den anderen\n(mehr)" else if i = 1 then "beide\ngleich" else if i = 2 then "niemanden" else if i = 3 then "mich\n(mehr)" else "weiß nicht"
    wert := fun l => match l.schuld with | .anderer => 0 | .beide => 1 | .keine => 2 | .ich => 3 | .unklar => 4
    nor := "NOR12024806", url := lUn `pflichtiger }

def schuldBaum : Baum LageU BlattS7 :=
  .frage schuldFrage fun i =>
    match i with
    | ⟨0, _⟩ => .blatt .schuldig66
    | ⟨1, _⟩ => .blatt .billig68
    | ⟨2, _⟩ => .blatt .ohne69
    | ⟨3, _⟩ => .blatt .keiner
    | ⟨_, _⟩ => .blatt .offen

def BlattS7.kasten : BlattS7 → Kasten
  | .schuldig66 => ⟨"v-66", "Angemessener\nUnterhalt, soweit\neigene Einkünfte\nund zumutbare\nArbeit nicht\nreichen.", .ende, "NOR12024806", lUn `unterhaltsrest⟩
  | .billig68 => ⟨"v-68", "Beitrag möglich,\nwenn Sie sich nicht\nerhalten können.\nDazu Bild 9.", .ende, "NOR12041167", lUn `ehegBeideSchuldigKein66⟩
  | .ohne69 => ⟨"v-69", "Nach Billigkeit\nzahlt, wer die\nScheidung verlangt\nhat. Dazu Bild 9.", .ende, "NOR40192571", lUn `pflichtiger⟩
  | .keiner => ⟨"v-kein", "Nach Verschulden\nmeist kein\nUnterhalt. Aber\nKind oder Haushalt:\nBild 9.", .ende, "NOR12041168", lUn `ehegPflichtigerNachAusspruch⟩
  | .offen => ⟨"v-offen", "Offen: beraten\nlassen. Nicht\nverzichten.", .ende, "NOR12024806", lUn `pflichtiger⟩

/-! ## Neuntes Bild: Unterhalt wegen Kind oder Haushalt (§ 68a) -/

structure LageK where
  kindBetreuung : Wertung
  haushalt : Wertung

inductive BlattK where
  | kind
  | haushalt
  | nichts
  | offen
  deriving DecidableEq, Repr

def kindBaum : Baum LageK BlattK :=
  .fragen2 "kind" "Können Sie nicht für\nsich sorgen, weil Sie\nein gemeinsames Kind\nbetreuen?" LageK.kindBetreuung "NOR12041168" (lUn `pflichtiger) .offen
    (.blatt .kind)
    (.fragen3 "haus" "Oder wegen Haushalt,\nKindern oder Pflege\nvon Angehörigen in\nder Ehe?" LageK.haushalt "NOR12041168" (lUn `pflichtiger)
      (.blatt .haushalt) (.blatt .nichts) (.blatt .offen))

def BlattK.kasten : BlattK → Kasten
  | .kind => ⟨"k-kind", "Unterhalt nach Bedarf,\nauch bei eigener Schuld;\nKind unter 5: vermutet.\nBei schweren eigenen\nVerfehlungen weniger\noder keiner.", .ende, "NOR12041168", lUn `pflichtiger⟩
  | .haushalt => ⟨"k-haus", "Unterhalt möglich, oft\nbefristet. Bei schweren\nVerfehlungen oder\nkurzer Ehe weniger\noder keiner.", .ende, "NOR12041168", lUn `pflichtiger⟩
  | .nichts => ⟨"k-nein", "Hier nicht. Es bleibt,\nwas Bild 7 und 8\nergeben.", .ende, "NOR12041168", lUn `pflichtiger⟩
  | .offen => ⟨"k-off", "Offen: beraten\nlassen. Nicht\nverzichten.", .ende, "NOR12041168", lUn `pflichtiger⟩

/-! ## Zehntes Bild: Sie sind geklagt -/

inductive Klage where
  | verschulden
  | zerruettung
  | andere
  | unklar
  deriving DecidableEq, Repr

structure LageB where
  klage : Klage

inductive BlattB where
  | mitschuld
  | ausspruch55
  | andere
  | offen
  deriving DecidableEq, Repr

def klageFrage : Frage LageB :=
  { id := "klage", text := "Womit wird die\nScheidung verlangt?", zahl := 4
    antwort := fun i => if i = 0 then "Verschulden" else if i = 1 then "Trennung\nseit 3+ Jahren" else if i = 2 then "anderes\n(Krankheit)" else "weiß nicht"
    wert := fun l => match l.klage with | .verschulden => 0 | .zerruettung => 1 | .andere => 2 | .unklar => 3
    nor := "NOR40192570", url := lEig }

def beklagtBaum : Baum LageB BlattB :=
  .frage klageFrage fun i =>
    match i with
    | ⟨0, _⟩ => .blatt .mitschuld
    | ⟨1, _⟩ => .blatt .ausspruch55
    | ⟨2, _⟩ => .blatt .andere
    | ⟨_, _⟩ => .blatt .offen

def BlattB.kasten : BlattB → Kasten
  | .mitschuld => ⟨"b-mit", "Ist der andere auch\nschuld: im Verfahren\ndie Mitschuld\nbeantragen. Auch wenn\nIhre Klagefrist vorbei\nist, kann das gehen.\nSofort beraten.", .ende, "NOR40192570", lEig⟩
  | .ausspruch55 => ⟨"b-55", "Ist der andere haupt-\nsächlich schuld: das\nim Verfahren fest-\nstellen lassen. Sonst\nverlieren Sie den\nUnterhalt wie in\nder Ehe.\nSofort beraten.", .ende, "NOR40192570", lEig⟩
  | .andere => ⟨"b-and", "Auch hier kann ein\nAntrag zur Schuld des\nanderen wichtig sein.\nSofort beraten.", .ende, "NOR40192570", lEig⟩
  | .offen => ⟨"b-off", "Offen: Klage mitnehmen\nund sofort beraten.", .ende, "NOR40192570", lEig⟩

/-! ## Die Bilder -/

def startDiagramm : Diagramm := zeichnen "Trennung: Was ist jetzt wichtig?" BlattS.kasten startBaum
def standDiagramm : Diagramm := zeichnen "Ehe: Wo stehen Sie?" BlattW.kasten standBaum
def einigDiagramm : Diagramm := zeichnen "Einvernehmliche Scheidung" BlattE.kasten einigBaum
def strittigDiagramm : Diagramm := zeichnen "Strittige Scheidung: Gründe" BlattT.kasten strittigBaum
def fristDiagramm : Diagramm := zeichnen "Aufteilung: die Jahresfrist" BlattF.kasten fristBaum
def teilDiagramm : Diagramm := zeichnen "Was wird geteilt?" BlattG.kasten teilBaum
def unterhaltDiagramm : Diagramm := zeichnen "Unterhalt nach der Scheidung" BlattU.kasten unterhaltBaum
def schuldDiagramm : Diagramm := zeichnen "Unterhalt: die Schuld im Urteil" BlattS7.kasten schuldBaum
def kindDiagramm : Diagramm := zeichnen "Unterhalt wegen Kind oder Haushalt" BlattK.kasten kindBaum
def beklagtDiagramm : Diagramm := zeichnen "Sie sind geklagt" BlattB.kasten beklagtBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Mit Beratung und, bei Kindern, Elternberatung führt das zweite Bild genau dann zum Antrag, wenn das Modell die Scheidung zulässt (sechs Monate, vollständige Regelung). -/
theorem trennung_einig_wie_modell (halb kinder v : Bool) :
    (auswerten ⟨.ofBool halb, .ja, if kinder then .beraten else .keine, .ofBool v⟩ einigBaum = .antrag) ↔
      einvernehmlicheScheidung (if halb then 6 else 5) true true kinder ⟨v, v, v⟩ = .scheidung := by
  cases halb <;> cases kinder <;> cases v <;> decide

/-- **Satz:** Die Zerrüttungsantworten des vierten Bildes treffen die Grenzen des Modells (36 und 72 Monate). -/
theorem trennung_zerr_wie_modell (a b c d : Bool) :
    zerruettung 72 a b c d = .stattgeben ∧ zerruettung 35 a b c d = .zuFrueh ∧
    auswerten ⟨.nein, .nein, .nein, .nein, .sechs⟩ strittigBaum = .sechs ∧ auswerten ⟨.nein, .nein, .nein, .nein, .drei⟩ strittigBaum = .drei ∧
    auswerten ⟨.nein, .nein, .nein, .nein, .darunter⟩ strittigBaum = .derzeit :=
  ⟨zerruettung_sechs_jahre_immer 72 (by omega) a b c d, zerruettung_vor_drei_jahren_nie 35 (by omega) a b c d,
    by decide, by decide, by decide⟩

/-- **Satz:** Die Verschuldensklage zeigt das vierte Bild genau bei schwerer, nicht verziehener Verfehlung, wenn die Sache weder zu alt
    ist noch eine Aufforderung sechs Monate zurückliegt. Nach einer Aufforderung zählen im Modell die Stillstandstage nicht. -/
theorem trennung_klage_wie_modell (verf verz alt auf : Bool) (d : Dauer55) (k a : Grundlagen.Datum) (s : Nat) :
    (auswerten ⟨.ofBool verf, .ofBool verz, .ofBool alt, .ofBool auf, d⟩ strittigBaum = .klage49 ↔
      verf = true ∧ verz = false ∧ alt = false ∧ auf = false) ∧ sechsMonateEnde57 k s (some a) = a.plusMonate 6 := by
  refine ⟨?_, rfl⟩
  cases verf <;> cases verz <;> cases alt <;> cases auf <;> cases d <;> decide

/-- **Satz:** Nach dem Jahr folgt das fünfte Bild dem Modell: Wird die Frage nach Anerkennung oder Antrag innerhalb dieses Jahres
    nur dann mit ja beantwortet, wenn beides stimmt, dann zeigt das Bild ‚Der Anspruch bleibt‘ genau dann, wenn das Modell (ohne
    behauptete Hemmung) ja sagt, und sonst ‚erloschen‘. -/
theorem trennung_frist_wie_modell (k : Grundlagen.Fristende.Fristkalender) (r t : Grundlagen.Datum) (g : Bool) :
    let l : LageF := ⟨.ja, .nein, .ofBool (g && decide (inJahresfrist95 k r t false = .ja))⟩
    (auswerten l fristBaum = .geltend ↔ anspruchBleibt k r t g false = .ja) ∧
    (auswerten l fristBaum = .erloschen ↔ anspruchBleibt k r t g false ≠ .ja) := by
  cases g
  · simp [anspruchBleibt]; decide
  · simp only [anspruchBleibt, ite_true, Bool.true_and]
    cases inJahresfrist95 k r t false <;> decide

/-- Die Sache zu den Antworten des sechsten Bildes. -/
def modellSache (pers unt eigen : Bool) (art : Sachart) (braucht kind : Bool) : Sache :=
  { art := match art with | .wohnung => .ehewohnung | .hausrat => .hausrat | _ => .ersparnis
    persoenlichOderBeruf := pers, zuUnternehmen := unt, eingebrachtOderGeerbtOderGeschenkt := eigen
    anderer_angewiesen := braucht, kindBedarf := kind }

/-- **Satz:** Bei klaren Antworten teilt das sechste Bild genau das, was das Modell aufteilt (`braucht` steht für vereinbart oder
    angewiesen, beim Hausrat nur für angewiesen). -/
theorem trennung_teilung_wie_modell (pers unt eigen braucht kind : Bool) (art : Sachart) (h : art ≠ .unklar) :
    (auswerten ⟨.ofBool pers, .ofBool unt, .ofBool eigen, art, .ofBool braucht, .ofBool kind⟩ teilBaum = .teilen) ↔
      aufteilbar (modellSache pers unt eigen art braucht kind) = true := by
  revert h
  cases pers <;> cases unt <;> cases eigen <;> cases braucht <;> cases kind <;> cases art <;> decide

/-- **Satz:** ‚Der andere (mehr)‘ passt zum Pflichtigen des Modells: allein oder überwiegend schuldig ist der Beklagte, wenn Sie klagen;
    beide gleich: kein Pflichtiger. -/
theorem trennung_schuld_wie_modell :
    pflichtiger .beklagterSchuldig = some .beklagter ∧ pflichtiger .beklagterUeberwiegt = some .beklagter ∧ pflichtiger .beideSchuldig = none ∧
    auswerten ⟨.nein, .nein, .nein, .anderer⟩ schuldBaum = .schuldig66 ∧ auswerten ⟨.nein, .nein, .nein, .beide⟩ schuldBaum = .billig68 ∧
    auswerten ⟨.nein, .nein, .nein, .keine⟩ schuldBaum = .ohne69 ∧ auswerten ⟨.nein, .nein, .nein, .ich⟩ schuldBaum = .keiner := by decide

/-- **Satz:** Wer geklagt wird und keinen Antrag stellt, bekommt weder Mitschuld noch Ausspruch; deshalb sagen die Kästen des zehnten
    Bildes ‚beantragen‘. -/
theorem trennung_beklagt_wie_modell (v : Bool) (r : Verschuldensausspruch.Klagerecht) (b w : Wertung) :
    Verschuldensausspruch.mitschuld60 false v r b = .nein ∧ Verschuldensausspruch.ausspruch61Abs3 false v false w = .nein ∧
    auswerten ⟨.verschulden⟩ beklagtBaum = .mitschuld ∧ auswerten ⟨.zerruettung⟩ beklagtBaum = .ausspruch55 :=
  have h := Verschuldensausspruch.ehegMitschuldOhneAntragNie ⟨2026, 12, 30⟩ v r b .nein w
  ⟨h.1, by cases v <;> cases w <;> rfl, by decide, by decide⟩

theorem trennung_verlinkt : alleKnotenVerlinkt startDiagramm = true ∧ alleKnotenVerlinkt standDiagramm = true ∧ alleKnotenVerlinkt einigDiagramm = true ∧ alleKnotenVerlinkt strittigDiagramm = true ∧
    alleKnotenVerlinkt fristDiagramm = true ∧ alleKnotenVerlinkt teilDiagramm = true ∧ alleKnotenVerlinkt unterhaltDiagramm = true ∧ alleKnotenVerlinkt schuldDiagramm = true ∧
    alleKnotenVerlinkt kindDiagramm = true ∧ alleKnotenVerlinkt beklagtDiagramm = true := by decide +kernel

theorem trennung_wohlgeformt : startDiagramm.Wohlgeformt ∧ standDiagramm.Wohlgeformt ∧ einigDiagramm.Wohlgeformt ∧ strittigDiagramm.Wohlgeformt ∧ fristDiagramm.Wohlgeformt ∧
    teilDiagramm.Wohlgeformt ∧ unterhaltDiagramm.Wohlgeformt ∧ schuldDiagramm.Wohlgeformt ∧ kindDiagramm.Wohlgeformt ∧ beklagtDiagramm.Wohlgeformt := by decide +kernel

theorem trennung_offen_sichtbar : offeneGezeichnet BlattS.kasten [startBaum] = true ∧ offeneGezeichnet BlattW.kasten [standBaum] = true ∧ offeneGezeichnet BlattE.kasten [einigBaum] = true ∧
    offeneGezeichnet BlattT.kasten [strittigBaum] = true ∧ offeneGezeichnet BlattF.kasten [fristBaum] = true ∧
    offeneGezeichnet BlattG.kasten [teilBaum] = true ∧ offeneGezeichnet BlattU.kasten [unterhaltBaum] = true ∧
    offeneGezeichnet BlattS7.kasten [schuldBaum] = true ∧ offeneGezeichnet BlattK.kasten [kindBaum] = true ∧
    offeneGezeichnet BlattB.kasten [beklagtBaum] = true := by decide +kernel

/-- **Satz:** Jedes Ergebnis ist in einem Bild erreichbar. -/
theorem trennung_jedes_blatt :
    startBaum.blaetter.eraseDups.length = 5 ∧ standBaum.blaetter.eraseDups.length = 6 ∧ einigBaum.blaetter.eraseDups.length = 6 ∧ strittigBaum.blaetter.eraseDups.length = 5 ∧
    fristBaum.blaetter.eraseDups.length = 5 ∧ teilBaum.blaetter.eraseDups.length = 5 ∧ unterhaltBaum.blaetter.eraseDups.length = 5 ∧
    schuldBaum.blaetter.eraseDups.length = 5 ∧ kindBaum.blaetter.eraseDups.length = 4 ∧ beklagtBaum.blaetter.eraseDups.length = 4 := by decide +kernel

end AustrianLawLean.EheG.DiagrammTrennung
