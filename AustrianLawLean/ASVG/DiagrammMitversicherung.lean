import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASVG.Angehoerige123
import AustrianLawLean.ASVG.Kindeseigenschaft
import AustrianLawLean.ASVG.Zusatzbeitrag51d

/-!
# Entscheidungsbaum ‚Mitversicherung von Angehörigen‘

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 16 (`NOR40275015`), § 51d (`NOR40275016`), § 123 (`NOR40275019`).

Drei Bilder: (1) Kinder (§ 123 Abs 1, 2, 4, 5, 10, 11), (2) Ehe, eingetragene Partnerschaft, Haushalt und Pflege (§ 123 Abs 2, 7, 7a, 8, 9, 10), (3) Zusatzbeitrag (§ 51d). Die Fragen richten sich nach der Versicherung, nicht nach der Person.
Die Weichen kommen aus `ASVG.Angehoerige123`, `ASVG.Kindeseigenschaft` und `ASVG.Zusatzbeitrag51d`.

## Befunde

* **Befund:** Ein Kind unter 18 im Kreis ist ohne weiteren Grund mitversichert, ab 18 nur mit einem Grund nach § 123 Abs 4 (`mv_alter_wie_modell`).
* **Befund:** Kinder und Pflegende kosten nie einen Zusatzbeitrag (`mv_beitrag_wie_modell`).

## Spannungen

Keine eigenen.

## Annahmen

* Die versicherte Person ist in Österreich krankenversichert.
* Ein erwachsenes Kind, das nur als haushaltsführende Person (Abs 7) mitversichert ist: ob § 51d Abs 3 Z 1 es befreit, ist offen (die Ziffer nennt Abs 7 nicht); das Bild fragt danach und lässt ‚unklar‘ zu.
* Verwandte unter zehn Monaten Hausgemeinschaft sind nach dem Modell offen.

## Nicht modelliert

Satzungsregeln (§ 123 Abs 8, § 124), EU- und Abkommensrecht, Versicherung nach GSVG, BSVG und B-KUVG, § 123 Abs 6 und 10 im Einzelnen.

Mutation (29. Dezember 2026, `-j 1`, nach der Nacharbeit): 126 gültige Mutanten, 62 getötet, 64 überlebt. Die Überlebenden sind vertauschte Verweisziele und Kastentexte (kein Satz hält sie fest), Zahlen in nie gewählten Antworten und Testdaten der Proben (Felder, die der Weg nicht erreicht); die Textzahlen der Fragen mit Beträgen hält seither ein eigener Satz fest.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Mitversicherung als Entscheidungsbaum (§§ 51d, 123 ASVG) | `mv_alter_wie_modell`, `mv_kreis_wie_modell`, `mv_haushalt_wie_modell`, `mv_pflege_wie_modell`, `mv_abs9_wie_modell`, `mv_ausland_wie_modell`, `mv_beitrag_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammMitversicherung

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open ASVG.Angehoerige123 (Haushalt Bezug Pflegeverhaeltnis Verhaeltnis123 Kategorie haushaltsfuehrend pflegend grundvoraussetzungen ausgeschlossen auslandsausschluss
  hausgemeinschaft kreis durchSatzung)

def lAn (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Angehoerige123 (`AustrianLawLean.ASVG.Angehoerige123 ++ n)
def lKi (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Kindeseigenschaft (`AustrianLawLean.ASVG.Kindeseigenschaft ++ n)
def lZu (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Zusatzbeitrag51d (`AustrianLawLean.ASVG.Zusatzbeitrag51d ++ n)

/-! ## Erstes Bild: Kinder -/

structure LageK where
  /-- Eigene Krankenversicherung oder Krankenfürsorge? -/
  eigene : Wertung
  /-- Gewöhnlich in Österreich, oder zur Ausbildung im Ausland? -/
  inland : Wertung
  /-- § 123 Abs 10: Arbeit oder Pension im Ausland oder bei einer internationalen Organisation? -/
  ausland : Wertung
  /-- Leibliches oder Adoptivkind (Wahlkind) der versicherten Person? -/
  eigenesKind : Wertung
  /-- Sonst: Stiefkind, Enkel oder Pflegekind? -/
  anderes : Wertung
  /-- Voraussetzung dafür erfüllt (Haushalt, Verpflegung, Bewilligung)? -/
  voraussetzung : Wertung
  unter18 : Wertung
  /-- Unter 27 in Ausbildung (Hochschule mit Familienbeihilfe oder ernsthaft studierend)? -/
  ausbildung : Wertung
  erwerbsunfaehig : Wertung
  /-- Erwerbslos seit 18 oder Ausbildungsende, noch keine 24 Monate? -/
  erwerbslos : Wertung
  /-- EU-Mobilitätsprogramm, unter 27? -/
  euProgramm : Wertung

inductive BlattK where
  | eigene
  | ausland
  | stief
  | sonst
  | mit
  | ohne
  | offen
  deriving DecidableEq, Repr

def alterBaum : Baum LageK BlattK :=
  .fragen2 "u18" "Ist das Kind noch\nnicht 18?" LageK.unter18 "NOR40275019" (lKi `angehoerig) .offen
    (.blatt .mit)
    (.fragen2 "ausb" "Unter 27 und in Ausbildung, die\ndie meiste Zeit braucht? (An Uni\noder FH: mit Familienbeihilfe\noder ernsthaft studierend)" LageK.ausbildung "NOR40275019" (lKi `ausbildungsGrund) .offen
      (.blatt .mit)
      (.fragen2 "krank" "Seit 18 (oder Ausbildungsende)\ndurch Krankheit oder Gebrechen\nerwerbsunfähig?" LageK.erwerbsunfaehig "NOR40275019" (lKi `angehoerig) .offen
        (.blatt .mit)
        (.fragen2 "los" "Seit 18 (oder Ausbildungsende)\nerwerbslos, und noch keine\n24 Monate?" LageK.erwerbslos "NOR40275019" (lKi `angehoerig) .offen
          (.blatt .mit)
          (.fragen2 "eu" "Unter 27 in einem EU-Programm\nzur Jugendmobilität?" LageK.euProgramm "NOR40275019" (lKi `angehoerig) .offen
            (.blatt .mit) (.blatt .ohne)))))

def kindBaum : Baum LageK BlattK :=
  .fragen3 "eigene" "Ist das Kind selbst kranken-\nversichert (auch Krankenfürsorge)?" LageK.eigene "NOR40275019" (lAn `grundvoraussetzungen)
    (.blatt .eigene)
    (.fragen2 "inland" "Lebt es gewöhnlich in Österreich,\noder macht es eine Ausbildung\nim Ausland?" LageK.inland "NOR40275019" (lAn `grundvoraussetzungen) .offen
      (.fragen2 "arbeit" "Arbeitet es im Ausland (so dass es\nhier versichert wäre) oder bei einer\ninternationalen Organisation, oder\nbezieht es eine Pension daraus?" LageK.ausland "NOR40275019" (lAn `auslandsausschluss) .offen
        (.blatt .ausland)
        (.fragen2 "eigenes" "Ist es Ihr leibliches\noder Adoptivkind?" LageK.eigenesKind "NOR40275019" (lAn `kreis) .offen
          alterBaum
          (.fragen2 "anderes" "Stiefkind (Kind Ihres Ehegatten\noder eingetragenen Partners),\nEnkel oder Pflegekind?" LageK.anderes "NOR40275019" (lAn `kreis) .offen
            (.fragen2 "vor" "Erfüllt? Stiefkind, Enkel: lebt bei\nIhnen (auch wenn es für Ausbildung\noder Heilbehandlung auswärts wohnt).\nPflegekind: unentgeltlich verpflegt,\nmit Bewilligung, oder bis 3. Grad\nverwandt oder verschwägert und bei\nIhnen gepflegt und erzogen." LageK.voraussetzung "NOR40275019" (lAn `hausgemeinschaft) .offen
              alterBaum (.blatt .stief))
            (.blatt .sonst))))
      (.blatt .ausland))
    (.blatt .offen)

def BlattK.kasten : BlattK → Kasten
  | .eigene => ⟨"k-eigene", "Keine Mitversicherung: Die eigene\nVersicherung gilt. Ausnahme Selbst-\nversicherung: Treten Sie wegen der\nMitversicherung aus.", .ende, "NOR40275019", lAn `grundvoraussetzungen⟩
  | .ausland => ⟨"k-ausland", "Nach dem ASVG nicht. In EU, EWR,\nSchweiz und Abkommensstaaten gelten\nandere Regeln: Kasse fragen.", .ende, "NOR40275019", lAn `grundvoraussetzungen⟩
  | .stief => ⟨"k-stief", "Nicht als Angehöriger. Vielleicht über\ndie Eltern des Kindes mitversichern\noder selbst versichern.", .ende, "NOR40275019", lAn `kreis⟩
  | .sonst => ⟨"k-sonst", "Nicht als Kind. Vielleicht passt\nBild 2 (Haushalt, Pflege).", .ende, "NOR40275019", lAn `kreis⟩
  | .mit => ⟨"k-mit", "Mitversichert. Bei der Kasse melden;\nKinder kosten keinen Zusatzbeitrag.\nAb 18 Nachweise schicken.", .ende, "NOR40275019", lKi `angehoerig⟩
  | .ohne => ⟨"k-ohne", "Als Kind nicht (mehr) mitversichert.\nVielleicht passt Bild 2 (Haushalt, Pflege).\nWar es mitversichert: Selbstversicherung\nohne Lücke nur mit Antrag binnen\n6 Wochen nach dem Ende.", .ende, "NOR40275015", lKi `angehoerig⟩
  | .offen => ⟨"k-offen", "Offen: Fragen Sie die Kasse.\nMelden Sie das Kind trotzdem an.", .ende, "NOR40275019", lAn `anspruch⟩

/-! ## Zweites Bild: Ehe, eingetragene Partnerschaft, Haushalt, Pflege -/

inductive Wer where
  | ehe
  | haushalt
  | pflege
  | anderes
  deriving DecidableEq, Repr

structure LageP where
  eigene : Wertung
  inland : Wertung
  /-- § 123 Abs 10: Arbeit oder Pension im Ausland oder bei einer internationalen Organisation? -/
  ausland : Wertung
  wer : Wer
  /-- § 123 Abs 9: ausgenommene Berufsgruppe oder Versorgung daraus? -/
  berufsgruppe : Wertung
  /-- § 123 Abs 7 Satz 1: Kreis der Verwandten oder nicht verwandt (oder schon bisher so versichert)? -/
  haushaltKreis : Wertung
  /-- § 123 Abs 7: die Bedingungen erfüllt? -/
  haushaltErfuellt : Wertung
  /-- § 123 Abs 7a Satz 2: im Kreis der Pflegenden? -/
  pflegeKreis : Wertung
  /-- § 123 Abs 7a Satz 1: die Bedingungen erfüllt? -/
  pflegeErfuellt : Wertung

inductive BlattP where
  | eigene
  | ausland
  | ehe
  | berufsgruppe
  | haushalt
  | haushaltNein
  | pflege
  | pflegeNein
  | andere
  | offen
  deriving DecidableEq, Repr

def werFrage : Frage LageP :=
  { id := "wer", text := "Wen wollen Sie mitversichern?\n(Lebensgefährten: Haushalt oder Pflege)", zahl := 4
    antwort := fun i => if i = 0 then "Ehe oder einge-\ntragene Partner-\nschaft" else if i = 1 then "jemand, der den\nHaushalt führt" else if i = 2 then "jemand, der\nSie pflegt" else "andere\nPerson"
    wert := fun l => match l.wer with | .ehe => 0 | .haushalt => 1 | .pflege => 2 | .anderes => 3
    nor := "NOR40275019", url := lAn `kreis }

def partnerBaum : Baum LageP BlattP :=
  .fragen3 "p-eigene" "Ist die Person selbst kranken-\nversichert (auch Krankenfürsorge)?" LageP.eigene "NOR40275019" (lAn `grundvoraussetzungen)
    (.blatt .eigene)
    (.fragen2 "p-inland" "Lebt sie gewöhnlich in\nÖsterreich?" LageP.inland "NOR40275019" (lAn `grundvoraussetzungen) .offen
      (.fragen2 "p-arbeit" "Arbeitet sie im Ausland (so dass sie\nhier versichert wäre) oder bei einer\ninternationalen Organisation, oder\nbezieht sie eine Pension daraus?" LageP.ausland "NOR40275019" (lAn `auslandsausschluss) .offen
        (.blatt .ausland)
        (.fragen2 "beruf" "Ausgenommene Berufsgruppe (z. B.\nFreiberufler, Notarversorgung)\noder Pension daraus?" LageP.berufsgruppe "NOR40275019" (lAn `ausgeschlossen) .offen
          (.blatt .berufsgruppe)
          (.frage werFrage fun i =>
            match i with
            | ⟨0, _⟩ => .blatt .ehe
            | ⟨1, _⟩ => .fragen2 "hkreis" "Ist sie Eltern- (auch Wahl-, Stief-,\nPflege-), Kind, Enkel oder Geschwister,\noder gar nicht mit Ihnen verwandt\n(oder schon bisher so versichert)?" LageP.haushaltKreis "NOR40275019" (lAn `haushaltsfuehrend) .offen
                  (.fragen2 "haus" "Seit 10 Monaten bei Ihnen; erzieht ein\nKind unter 18 im Haushalt oder führt\nseit dieser Zeit unentgeltlich den\nHaushalt; kein arbeitsfähiger Ehegatte\noder eingetragener Partner im Haus-\nhalt; niemand sonst so versichert?" LageP.haushaltErfuellt "NOR40275019" (lAn `haushaltsfuehrend) .offen
                    (.blatt .haushalt) (.blatt .haushaltNein))
                  (.blatt .haushaltNein)
            | ⟨2, _⟩ => .fragen2 "pkreis" "Ist sie Ehegatte, eingetragener Partner,\nverwandt oder verschwägert (gerade\nLinie, Seite bis 4. Grad), Wahl-, Stief-\noder Pflegekind oder -elternteil, oder\ngilt für sie die Haushaltsregel?" LageP.pflegeKreis "NOR40275019" (lAn `pflegend) .offen
                  (.fragen2 "pflege" "Pflegegeld ab Stufe 3, und sie pflegt\nSie zu Hause mit fast ganzer\nArbeitskraft, nicht beruflich?" LageP.pflegeErfuellt "NOR40275019" (lAn `pflegend) .offen
                    (.blatt .pflege) (.blatt .pflegeNein))
                  (.blatt .pflegeNein)
            | ⟨_, _⟩ => .blatt .andere)))
      (.blatt .ausland))
    (.blatt .offen)

def BlattP.kasten : BlattP → Kasten
  | .eigene => ⟨"p-eig", "Keine Mitversiche-\nrung: Die eigene\nVersicherung gilt.\nWer nur selbst-\nversichert ist, kann\ndafür austreten.", .ende, "NOR40275019", lAn `grundvoraussetzungen⟩
  | .ausland => ⟨"p-ausland", "Nach dem ASVG nicht.\nIn EU, EWR, Schweiz\nund Abkommensstaaten\ngelten andere Regeln:\nKasse fragen.", .ende, "NOR40275019", lAn `grundvoraussetzungen⟩
  | .ehe => ⟨"p-ehe", "Mitversichert. Bei\nder Kasse melden.\nZusatzbeitrag:\ndrittes Bild.", .ende, "NOR40275019", lAn `kreis⟩
  | .berufsgruppe => ⟨"p-beruf", "Keine Mitversiche-\nrung aus dieser\nVersicherung. Kasse\nfragen.", .ende, "NOR40275019", lAn `ausgeschlossen⟩
  | .haushalt => ⟨"p-haus", "Mitversichert. Nur\neine Person kann es\nso sein.\nZusatzbeitrag:\ndrittes Bild.", .ende, "NOR40275019", lAn `haushaltsfuehrend⟩
  | .haushaltNein => ⟨"p-haus-n", "So nicht. War die\nPerson es schon und\nkann nicht mehr,\nbleibt sie es.\nVerwandte unter 10\nMonaten: Kasse\nfragen.", .ende, "NOR40275019", lAn `haushaltsfuehrend⟩
  | .pflege => ⟨"p-pflege", "Mitversichert, ohne\nZusatzbeitrag. Bei\nder Kasse melden.", .ende, "NOR40275019", lAn `pflegend⟩
  | .pflegeNein => ⟨"p-pflege-n", "So nicht. Vielleicht\nals Haushalts-\nführende oder mit\nSelbstversicherung\nfür Pflegende.", .ende, "NOR40275019", lAn `pflegend⟩
  | .andere => ⟨"p-andere", "Nur Verwandte, Wahl-\noder Stiefeltern, wenn\ndie Satzung es vorsieht,\ndie Person bei Ihnen\nlebt und Sie sie ganz\noder überwiegend\nerhalten. Kasse fragen.", .ende, "NOR40275019", lAn `durchSatzung⟩
  | .offen => ⟨"p-offen", "Offen: Kasse fragen.\nDie Person trotzdem\nanmelden.", .ende, "NOR40275019", lAn `anspruch⟩

/-! ## Drittes Bild: Zusatzbeitrag -/

/-- Ein Cent-Betrag mit zwei Nachkommastellen. -/
def euroGenau (c : Nat) : String := Grundlagen.DiagrammLinks.tausender (c / 100) ++ "," ++ (if c % 100 < 10 then "0" else "") ++ toString (c % 100) ++ " €"

/-- Die Frage nach dem Einkommen mit den Richtsätzen aus dem Modell. -/
def netto : String :=
  "Ihr Nettoeinkommen im Monat: höchstens\n" ++ euroGenau ASVG.Beitragsgrundlage.richtsatzPaar2026 ++ " (2026) oder\n" ++
    euroGenau ASVG.Beitragsgrundlage.richtsatzPaar2027 ++ " (2027)?"

structure LageZ where
  kindOderPflege : Wertung
  erziehung : Wertung
  pflegegeld : Wertung
  geringesEinkommen : Wertung

inductive BlattZ where
  | keiner
  | antrag
  | voll
  | offen
  deriving DecidableEq, Repr

def beitragBaum : Baum LageZ BlattZ :=
  .fragen3 "kp" "Mitversichert als Kind (auch Stief-,\nPflegekind, Enkel) oder weil sie Sie\npflegt? (Erwachsenes Kind, das nur\nden Haushalt führt: unklar)" LageZ.kindOderPflege "NOR40275016" (lZu `befreit)
    (.blatt .keiner)
    (.fragen2 "erz" "Erzieht die Person ein Kind unter 18\nim Haushalt, oder hat sie mindestens\nvier Jahre Kinder erzogen?" LageZ.erziehung "NOR40275016" (lZu `befreit) .offen
      (.blatt .keiner)
      (.fragen2 "pg" "Hat die Person selbst Pflegegeld\nab Stufe 3?" LageZ.pflegegeld "NOR40275016" (lZu `befreit) .offen
        (.blatt .keiner)
        (.fragen2 "netto" netto LageZ.geringesEinkommen "NOR40275016" (lZu `folge2026) .offen
          (.blatt .antrag) (.blatt .voll))))
    (.blatt .offen)

def BlattZ.kasten : BlattZ → Kasten
  | .keiner => ⟨"z-keiner", "Kein Zusatzbeitrag.", .ende, "NOR40275016", lZu `befreit⟩
  | .antrag => ⟨"z-antrag", "Die Kasse muss den Beitrag erlassen\noder senken. Stellen Sie einen Antrag.", .ende, "NOR40275016", lZu `folge2026⟩
  | .voll => ⟨"z-voll", "Zusatzbeitrag: 3,4 Prozent Ihrer Bei-\ntragsgrundlage, Sie zahlen ihn selbst.\nBei sozialer Not: Antrag auf Erlass\noder Senkung.", .ende, "NOR40275016", lZu `betrag⟩
  | .offen => ⟨"z-offen", "Offen: Fragen Sie die Kasse, ob ein\nZusatzbeitrag anfällt.", .ende, "NOR40275016", lZu `folge2026⟩

def kindDiagramm : Diagramm :=
  zeichnen "Mitversicherung: Kinder\nSie sind selbst krankenversichert. Unsicher? Kasse fragen." BlattK.kasten kindBaum

def partnerDiagramm : Diagramm :=
  zeichnen "Mitversicherung: Ehe, eingetragene Partnerschaft, Haushalt, Pflege\nSie sind selbst krankenversichert." BlattP.kasten partnerBaum

def beitragDiagramm : Diagramm :=
  zeichnen "Mitversicherung: Kostet sie einen Zusatzbeitrag?\nNur, wenn Sie jemanden mitversichern können." BlattZ.kasten beitragBaum

/-! ## Vergleich mit dem Modell -/

/-- Kind ohne eigene Versicherung im Inland, leiblich, ohne Gründe ab 18 außer den angegebenen. -/
def lageK (unter18 ausbildung erwerbsunfaehig erwerbslos eu : Wertung) : LageK := ⟨.nein, .ja, .nein, .ja, .nein, .nein, unter18, ausbildung, erwerbsunfaehig, erwerbslos, eu⟩

/-- **Satz:** Ein Kind mit den Antworten aus den Modellangaben: ‚mitversichert‘ genau dann, wenn `angehoerig` ja sagt (ab 18; Alter, Ausbildung, Hochschule, Erwerbsunfähigkeit, Erwerbslosigkeit, EU-Programm). -/
theorem mv_alter_wie_modell (alter monate : Nat) (ausb hoch beih unf los eu : Bool) (h : 18 ≤ alter) (hm : ASVG.Kindeseigenschaft.monatePassen alter monate = true) :
    let k : ASVG.Kindeseigenschaft.Kind := ⟨alter, .ofBool ausb, hoch, .ofBool beih, .ofBool unf⟩
    auswerten (lageK .nein (ASVG.Kindeseigenschaft.ausbildungsGrund k) (.ofBool unf) (.ofBool (los && decide (monate < 24))) (.ofBool (decide (alter < 27) && eu))) kindBaum =
      (if ASVG.Kindeseigenschaft.angehoerig k (.ofBool los) monate (.ofBool eu) = some .ja then BlattK.mit else .ohne) := by
  have h18 : ¬ alter < 18 := Nat.not_lt.mpr h
  simp only [ASVG.Kindeseigenschaft.angehoerig, ASVG.Kindeseigenschaft.ausbildungsGrund, hm, h18]
  cases ausb <;> cases hoch <;> cases beih <;> cases unf <;> cases los <;> cases eu <;>
    by_cases h1 : alter < 27 <;> by_cases h2 : monate < 24 <;> simp [h1, h2] <;> decide

/-- **Satz:** Bei Stiefkindern und Enkeln entscheidet die Hausgemeinschaft samt vorübergehendem Aufenthalt und Obsorge Dritter (`kreis`, `hausgemeinschaft`). -/
theorem mv_kreis_wie_modell (a b c : Wertung) :
    auswerten ⟨.nein, .ja, .nein, .nein, .ja, kreis .stiefkindOderEnkel (hausgemeinschaft a b c) .nein .nein, .ja, .nein, .nein, .nein, .nein⟩ kindBaum =
      (match hausgemeinschaft a b c with | .ja => BlattK.mit | .nein => .stief | .offen => .offen) := by
  cases a <;> cases b <;> cases c <;> rfl

/-- **Satz:** Beim Haushalt folgt der Baum `haushaltsfuehrend`: ‚ja‘ führt zum Kasten ‚mitversichert‘, ‚nein‘ zu ‚so nicht‘, ‚offen‘ zum Nachfragen. Gilt, wenn die Person nicht schon früher so
    versichert war; dann entfällt die Frage nach dem Kreis. -/
theorem mv_haushalt_wie_modell (h : Haushalt) (hw : h.warAngehoerigJetztVerhindert = .nein) :
    auswerten ⟨.nein, .ja, .nein, .haushalt, .nein, .ofBool (h.bezug != .anderweitigVerwandt), haushaltsfuehrend h, .nein, .nein⟩ partnerBaum =
      (match haushaltsfuehrend h with | .ja => BlattP.haushalt | .nein => .haushaltNein | .offen => .offen) := by
  obtain ⟨bez, m, k, f, p, a, w⟩ := h
  cases hw
  cases bez
  · cases e : haushaltsfuehrend ⟨.imKreis, m, k, f, p, a, .nein⟩ <;> rfl
  · cases e : haushaltsfuehrend ⟨.nichtVerwandt, m, k, f, p, a, .nein⟩ <;> rfl
  · have : haushaltsfuehrend ⟨.anderweitigVerwandt, m, k, f, p, a, .nein⟩ = .nein := by
      cases k <;> cases f <;> cases p <;> cases a <;> rfl
    rw [this]; rfl

/-- **Satz:** Bei der Pflege folgt der Baum `pflegend`: der Kreis ist die erste Frage, Stufe und Pflege die zweite. -/
theorem mv_pflege_wie_modell (v : Pflegeverhaeltnis) (stufe : Nat) (g n h : Wertung) :
    auswerten ⟨.nein, .ja, .nein, .pflege, .nein, .nein, .nein, .ofBool (v != .andere), pflegend .verwandt stufe g n h⟩ partnerBaum =
      (match pflegend v stufe g n h with | .ja => BlattP.pflege | .nein => .pflegeNein | .offen => .offen) := by
  have gleich : ∀ w : Pflegeverhaeltnis, w ≠ .andere → pflegend w stufe g n h = pflegend .verwandt stufe g n h := by
    intro w hw; cases w <;> first | rfl | exact absurd rfl hw
  cases v with
  | andere =>
    have : pflegend .andere stufe g n h = .nein := by
      cases g <;> cases n <;> cases h <;> (unfold pflegend; by_cases h3 : 3 ≤ stufe <;> simp [h3] <;> rfl)
    rw [this]; rfl
  | ehegatteOderPartner => rw [gleich .ehegatteOderPartner (by decide)]; cases e : pflegend .verwandt stufe g n h <;> rfl
  | verwandt => cases e : pflegend .verwandt stufe g n h <;> rfl
  | personNachAbs7 => rw [gleich .personNachAbs7 (by decide)]; cases e : pflegend .verwandt stufe g n h <;> rfl

/-- **Satz:** Die Berufsgruppen des § 123 Abs 9 sperren in jedem Zweig des zweiten Bildes (Ehe, Haushalt, Pflege, Satzung), nicht bei Kindern. -/
theorem mv_abs9_wie_modell (k : Kategorie) (_hk : k ≠ .kindUndEnkel) (b : Wertung) (w : Wer) (hh he pk pe : Wertung) :
    (ausgeschlossen k b = .ja → auswerten ⟨.nein, .ja, .nein, w, ausgeschlossen k b, hh, he, pk, pe⟩ partnerBaum = .berufsgruppe) ∧
    (ausgeschlossen k b = .offen → auswerten ⟨.nein, .ja, .nein, w, ausgeschlossen k b, hh, he, pk, pe⟩ partnerBaum = .offen) := by
  refine ⟨fun h => ?_, fun h => ?_⟩ <;> (rw [h]; rfl)

/-- **Satz:** Arbeit oder Pension im Ausland oder bei einer internationalen Organisation (§ 123 Abs 10) führt in beiden Bildern zu ‚nach dem ASVG nicht‘. -/
theorem mv_ausland_wie_modell (e p i : Wertung) (h : auslandsausschluss e p i = .ja) :
    auswerten ⟨.nein, .ja, auslandsausschluss e p i, .ja, .nein, .nein, .ja, .nein, .nein, .nein, .nein⟩ kindBaum = .ausland ∧
    auswerten ⟨.nein, .ja, auslandsausschluss e p i, .ehe, .nein, .nein, .nein, .nein, .nein⟩ partnerBaum = .ausland := by
  rw [h]; exact ⟨rfl, rfl⟩

/-- **Satz:** Die ersten Kästen beider Bilder passen zu `grundvoraussetzungen` und zur Satzung (§ 123 Abs 1 und 8): Eigene Versicherung oder kein Inlandsaufenthalt heißt nein, die Satzung allein genügt nicht. -/
theorem mv_grund_wie_modell :
    grundvoraussetzungen false .ja .nein .ja .nein = .nein ∧ auswerten ⟨.ja, .ja, .nein, .ehe, .nein, .nein, .nein, .nein, .nein⟩ partnerBaum = .eigene ∧
    grundvoraussetzungen false .nein .nein .nein .nein = .nein ∧ auswerten ⟨.nein, .nein, .nein, .ehe, .nein, .nein, .nein, .nein, .nein⟩ partnerBaum = .ausland ∧
    durchSatzung .nein .ja .ja = .nein ∧ auswerten ⟨.nein, .ja, .nein, .anderes, .nein, .nein, .nein, .nein, .nein⟩ partnerBaum = .andere := by
  decide

/-- **Satz:** Das dritte Bild folgt `folge2026` (§ 51d). -/
theorem mv_beitrag_wie_modell (l : ASVG.Zusatzbeitrag51d.Lage) :
    auswerten ⟨.ofBool l.befreiteGruppe, .ofBool (l.erziehtKind || decide (4 ≤ l.erziehungsjahre)), .ofBool (decide (3 ≤ l.pflegestufe)),
        .ofBool (decide (l.nettoCent ≤ ASVG.Beitragsgrundlage.richtsatzPaar2026))⟩ beitragBaum =
      (match ASVG.Zusatzbeitrag51d.folge2026 l with | .keiner => BlattZ.keiner | .erlassenOderHerabgesetzt => .antrag | .voll => .voll) := by
  obtain ⟨a, b, j, s, n⟩ := l
  unfold ASVG.Zusatzbeitrag51d.folge2026 ASVG.Zusatzbeitrag51d.befreit
  by_cases h4 : 4 ≤ j <;> by_cases h3 : 3 ≤ s <;> by_cases hn : n ≤ ASVG.Beitragsgrundlage.richtsatzPaar2026 <;> cases a <;> cases b <;>
    simp [h4, h3, hn] <;> rfl

/-- **Satz:** Dasselbe für 2027 mit `folge2027`. -/
theorem mv_beitrag_2027 (l : ASVG.Zusatzbeitrag51d.Lage) :
    auswerten ⟨.ofBool l.befreiteGruppe, .ofBool (l.erziehtKind || decide (4 ≤ l.erziehungsjahre)), .ofBool (decide (3 ≤ l.pflegestufe)),
        .ofBool (decide (l.nettoCent ≤ ASVG.Beitragsgrundlage.richtsatzPaar2027))⟩ beitragBaum =
      (match ASVG.Zusatzbeitrag51d.folge2027 l with | .keiner => BlattZ.keiner | .erlassenOderHerabgesetzt => .antrag | .voll => .voll) := by
  obtain ⟨a, b, j, s, n⟩ := l
  unfold ASVG.Zusatzbeitrag51d.folge2027 ASVG.Zusatzbeitrag51d.befreit
  by_cases h4 : 4 ≤ j <;> by_cases h3 : 3 ≤ s <;> by_cases hn : n ≤ ASVG.Beitragsgrundlage.richtsatzPaar2027 <;> cases a <;> cases b <;>
    simp [h4, h3, hn] <;> rfl

/-- **Satz:** Die Einkommensfrage nennt die Richtsätze 2026 und 2027 aus dem Modell, mit zwei Nachkommastellen. -/
theorem mv_netto_text : netto = "Ihr Nettoeinkommen im Monat: höchstens\n2 064,12 € (2026) oder\n2 132,24 € (2027)?" ∧ euroGenau 5 = "0,05 €" := by
  decide +kernel

theorem mv_offen_sichtbar : offeneGezeichnet BlattK.kasten [kindBaum] = true ∧ offeneGezeichnet BlattP.kasten [partnerBaum] = true ∧ offeneGezeichnet BlattZ.kasten [beitragBaum] = true := by decide +kernel

theorem mv_verlinkt : alleKnotenVerlinkt kindDiagramm = true ∧ alleKnotenVerlinkt partnerDiagramm = true ∧ alleKnotenVerlinkt beitragDiagramm = true := by decide +kernel

theorem mv_wohlgeformt : kindDiagramm.Wohlgeformt ∧ partnerDiagramm.Wohlgeformt ∧ beitragDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem mv_pfeile_eindeutig :
    (kindDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (partnerDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (beitragDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade -/

def werte : List Wertung := [.ja, .nein, .offen]
def probenK : List LageK := werte.flatMap fun a => werte.flatMap fun b => werte.flatMap fun c => werte.flatMap fun d => werte.map fun e => ⟨a, b, c, d, e, .ja, .ja, .nein, .nein, .nein, .nein⟩
def probenK2 : List LageK := werte.flatMap fun a => werte.flatMap fun b => werte.flatMap fun c => werte.map fun d => ⟨.nein, .ja, .nein, .ja, .nein, .nein, .nein, a, b, c, d⟩
def probenP : List LageP := [Wer.ehe, .haushalt, .pflege, .anderes].flatMap fun w => werte.flatMap fun a => werte.flatMap fun b => werte.map fun c => ⟨.nein, .ja, a, w, b, c, c, c, c⟩
def probenZ : List LageZ := werte.flatMap fun a => werte.flatMap fun b => werte.flatMap fun c => werte.map fun d => ⟨a, b, c, d⟩

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem mv_proben :
    (probenK.map fun l => auswerten l kindBaum) = [.eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .eigene, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .mit, .mit, .mit, .mit, .sonst, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen] ∧
    (probenK2.map fun l => auswerten l kindBaum) = [.mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .mit, .ohne, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen] ∧
    (probenP.map fun l => auswerten l partnerBaum) = [.ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .berufsgruppe, .berufsgruppe, .berufsgruppe, .ehe, .ehe, .ehe, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .berufsgruppe, .berufsgruppe, .berufsgruppe, .haushalt, .haushaltNein, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .berufsgruppe, .berufsgruppe, .berufsgruppe, .pflege, .pflegeNein, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .ausland, .berufsgruppe, .berufsgruppe, .berufsgruppe, .andere, .andere, .andere, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen] ∧
    (probenZ.map fun l => auswerten l beitragBaum) = [.keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .keiner, .antrag, .voll, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem mv_kanten :
    (kindDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["eigene|ja|k-eigene", "eigene|nein|inland", "inland|ja|arbeit", "arbeit|ja|k-ausland", "arbeit|nein|eigenes", "eigenes|ja|u18", "u18|ja|k-mit", "u18|nein|ausb", "ausb|ja|k-mit", "ausb|nein|krank", "krank|ja|k-mit", "krank|nein|los", "los|ja|k-mit", "los|nein|eu", "eu|ja|k-mit", "eu|nein|k-ohne", "eigenes|nein|anderes", "anderes|ja|vor", "vor|ja|u18", "vor|nein|k-stief", "anderes|nein|k-sonst", "inland|nein|k-ausland", "eigene|unklar|k-offen"] ∧
    (partnerDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["p-eigene|ja|p-eig", "p-eigene|nein|p-inland", "p-inland|ja|p-arbeit", "p-arbeit|ja|p-ausland", "p-arbeit|nein|beruf", "beruf|ja|p-beruf", "beruf|nein|wer", "wer|Ehe oder einge-\ntragene Partner-\nschaft|p-ehe", "wer|jemand, der den\nHaushalt führt|hkreis", "hkreis|ja|haus", "haus|ja|p-haus", "haus|nein|p-haus-n", "hkreis|nein|p-haus-n", "wer|jemand, der\nSie pflegt|pkreis", "pkreis|ja|pflege", "pflege|ja|p-pflege", "pflege|nein|p-pflege-n", "pkreis|nein|p-pflege-n", "wer|andere\nPerson|p-andere", "p-inland|nein|p-ausland", "p-eigene|unklar|p-offen"] ∧
    (beitragDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["kp|ja|z-keiner", "kp|nein|erz", "erz|ja|z-keiner", "erz|nein|pg", "pg|ja|z-keiner", "pg|nein|netto", "netto|ja|z-antrag", "netto|nein|z-voll", "kp|unklar|z-offen"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammMitversicherung
