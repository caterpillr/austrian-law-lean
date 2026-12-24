import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.SeeversicherungAbrechnung
import AustrianLawLean.UGB.SeeversicherungHavereiLast

/-!
# Seeversicherung: Die Klauseln ‚für behaltene Ankunft‘ und ‚außer im Strandungsfall‘ (§§ 850 bis 853 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 850 (`NOR12022387`), § 851 (`NOR12022388`), § 852 (`NOR12022389`), § 853 (`NOR12022390`).

Weiter zitiert: § 834 (`NOR12022371`), § 845 (`NOR12022382`), § 847 (`NOR12022384`), § 186 VersVG (`NOR12037726`).

Fünftes Buch ‚Seehandel‘, Zehnter Abschnitt ‚Versicherung gegen die Gefahren der Seeschifffahrt‘, Vierter Titel ‚Umfang der Gefahr‘. Laut RIS in Kraft seit 1. März 1939; je eine gespeicherte Fassung. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen). Das VersVG ist auf die Seeversicherung nicht anzuwenden (§ 186 VersVG).

**Schnittstellen.** Die Posten des § 834 sind die des Moduls zur Haverei (`SeeversicherungHavereiLast.Posten834`), die Grenze von drei Prozent rechnet `SeeversicherungAbrechnung.ueberschreitetFranchise`. § 852 benützt dieselbe Funktion wie § 851: Eingabe ist dann, ob der Schaden aus Bruch entsteht.

Zitate:
* **§ 850 UGB:**
  * § 850 Abs 1: „Ist der Vertrag mit der Klausel: … für behaltene Ankunft … abgeschlossen, so endet die Gefahr für den Versicherer schon mit dem Zeitpunkt, in welchem das Schiff im Bestimmungshafen am gebräuchlichen oder gehörigen Platze den Anker hat fallen lassen oder befestigt ist.“
  * § 850 Abs 2 Satz 1: „Auch haftet der Versicherer nur:“
  * § 850 Abs 2 Z 1: „bei der auf das Schiff sich beziehenden Versicherung, wenn entweder ein Totalverlust eintritt oder wenn das Schiff abandonniert (§ 861) oder infolge eines Unfalls vor der Erreichung des Bestimmungshafens wegen Reparaturunfähigkeit oder wegen Reparaturunwürdigkeit verkauft wird (§ 873);“
  * § 850 Abs 2 Z 2 Satz 1: „bei der auf Güter sich beziehenden Versicherung, wenn die Güter oder ein Teil der Güter infolge eines Unfalls den Bestimmungshafen nicht erreichen, insbesondere wenn sie vor der Erreichung des Bestimmungshafens infolge eines Unfalls verkauft werden.“
  * § 850 Abs 2 Z 2 Satz 2: „Erreichen die Güter den Bestimmungshafen, so haftet der Versicherer weder für eine Beschädigung noch für einen Verlust, der die Folge einer Beschädigung ist.“
  * § 850 Abs 3: „Überdies hat der Versicherer in keinem Falle die im § 834 erwähnten Beiträge, Aufopferungen und Kosten zu tragen.“
* **§ 851 UGB:**
  * § 851 Abs 1 Satz 1: „Ist der Vertrag mit der Klausel: … frei von Beschädigung außer im Strandungsfall … abgeschlossen, so haftet der Versicherer nicht für einen Schaden, der aus einer Beschädigung entsteht, ohne Unterschied, ob der Schaden in einer Wertsverringerung oder in einem gänzlichen oder teilweisen Verlust und insbesondere darin besteht, daß die versicherten Güter gänzlich verdorben und in ihrer ursprünglichen Beschaffenheit zerstört den Bestimmungshafen erreichen oder während der Reise wegen Beschädigung und drohenden Verderbs verkauft worden sind, es sei denn, daß das Schiff oder das Leichterfahrzeug, in welchem sich die versicherten Güter befanden, gestrandet ist.“
  * § 851 Abs 1 Satz 2: „Der Strandung werden folgende Seeunfälle gleichgeachtet: Kentern, Sinken, Zerbrechen des Rumpfes, Scheitern und jeder Seeunfall, durch den das Schiff oder das Leichterfahrzeug reparaturunfähig geworden ist.“
  * § 851 Abs 2 Satz 1: „Hat sich eine Strandung oder ein dieser gleichzuachtender anderer Seeunfall ereignet, so haftet der Versicherer für jede drei Prozent (§ 845) übersteigende Beschädigung, die infolge eines solchen Seeunfalls entstanden ist, nicht aber für eine sonstige Beschädigung.“
  * § 851 Abs 2 Satz 2: „Es wird vermutet, daß eine Beschädigung, die möglicherweise Folge des eingetretenen Seeunfalls sein kann, infolge des Unfalls entstanden sei.“
  * § 851 Abs 3 Satz 1: „Für jeden Schaden, der nicht aus einer Beschädigung entsteht, haftet der Versicherer, ohne Unterschied, ob sich eine Strandung oder ein anderer der erwähnten Unfälle zugetragen hat oder nicht, in derselben Weise, als wenn der Vertrag ohne die Klausel abgeschlossen wäre.“
  * § 851 Abs 3 Satz 2: „Jedenfalls haftet er für die im § 834 unter Nr. 1, 2, 4 erwähnten Beiträge, Aufopferungen und Kosten, für die im § 834 unter Nr. 3 erwähnten Kosten aber nur dann, wenn sie zur Abwendung eines ihm zur Last fallenden Verlustes verausgabt worden sind.“
  * § 851 Abs 4: „Eine Beschädigung, die ohne Selbstentzündung durch Feuer oder durch Löschung eines solchen Feuers oder durch Beschießen entstanden ist, wird als eine solche Beschädigung, von welcher der Versicherer durch die Klausel befreit wird, nicht angesehen.“
* **§ 852 UGB:**
  * § 852: „Wenn der Vertrag mit der Klausel: … frei von Bruch außer im Strandungsfall … abgeschlossen ist, so finden die Vorschriften des § 851 mit der Maßgabe Anwendung, daß der Versicherer für Bruch insoweit haftet, als er nach § 851 für Beschädigung aufzukommen hat.“
* **§ 853 UGB:**
  * § 853 Satz 1: „Eine Strandung im Sinne der §§ 851, 852 ist vorhanden, wenn das Schiff unter nicht gewöhnlichen Verhältnissen der Seeschiffahrt auf den Grund festgerät und nicht wieder flott wird oder zwar wieder flott wird, jedoch entweder“
  * § 853 Z 1: „nur unter Anwendung ungewöhnlicher Maßregeln, wie Kappen der Masten, Werfen oder Löschung eines Teiles der Ladung und dergleichen, oder durch den Eintritt einer ungewöhnlich hohen Flut, nicht aber ausschließlich durch Anwendung gewöhnlicher Maßregeln, wie Winden auf den Anker, Backstellen der Segel und dergleichen, oder“
  * § 853 Z 2: „erst nachdem das Schiff durch das Festgeraten einen erheblichen Schaden am Schiffskörper erlitten hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS, Justiz, Rechtssätze): ‚UGB §N‘ und ‚HGB §N‘ je für die §§ 850 bis 884: keine Treffer. Wortsuchen in Justiz, VwGH und VfGH, je in Rechtssätzen und Entscheidungstexten (Trefferzahlen Justiz, Rechtssätze und Entscheidungstexte): ‚Seeversicherung‘ 0 und 2, ‚Transportversicherung‘ 33 und 120, ‚Totalverlust‘ 9 und 159, ‚Abandon‘ 4 und 2, ‚Strandung‘ 0 und 6, ‚Verschollenheit‘ 6 und 32, ‚Teilschaden‘ 9 und 91, ‚Seeschiff UND Versicherer‘ 0 und 1; VwGH: ‚Totalverlust‘ 2 und 45, ‚Transportversicherung‘ 0 und 12, ‚Verschollenheit‘ 1 und 1, ‚Teilschaden‘ 0 und 1, sonst 0; VfGH: ‚Totalverlust‘ 0 und 4, ‚Transportversicherung‘ 0 und 2, ‚Verschollenheit‘ 1 und 4, sonst 0. Gelesen wurden nur die unten genannten Fundstellen, die übrigen Treffer nicht. Zu den §§ 850 bis 884 wurde darin keine Entscheidung gefunden. Zu ‚Strandung‘ (Ausschnitte der sechs Entscheidungstexte, darunter 7Ob12/99m, 7Ob44/83, 7Ob161/17b): vertragliche Bedingungen für Jachten, Sportboote und Binnentransporte, nicht diese Paragraphen. 7Ob12/99m betrifft eine Klausel ‚frei von Beschädigung‘ in den AÖTB 1988 für Tankkähne auf der Donau; das ist eine Vertragsbedingung im Binnenverkehr, nicht § 851, und wird nicht übertragen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 850 Abs 1 nennt nur das frühere Ende der Gefahr; ob sie in anderen Fällen noch früher endet, sagt er nicht.
* § 853 ist eine Definition: Fehlt ein Merkmal, rechnet das Modell keine Strandung im Sinne der §§ 851, 852.
* § 851 Abs 2 sagt ‚jede‘ Beschädigung über drei Prozent, die infolge eines solchen Seeunfalls entstanden ist. Das Modell misst je Unfall: Der Aufrufer gibt den Schaden des ganzen Unfalls zusammen ein, nicht je beschädigtem Stück (Lesart; Gegenlesart: jede Beschädigung für sich). Bezugsgröße ist der Versicherungswert (§ 845 Abs 1), ohne die Ermittlungskosten.
* § 847 (vereinbarte Prozente) ändert nach seinem Wortlaut die §§ 845 und 846; ob eine Abrede auch auf die drei Prozent des § 851 wirkt, sagt das Gesetz nicht, das Modell bleibt bei drei.
* Ob die Vermutung des § 851 Abs 2 Satz 2 widerlegt ist, ist eine Eingabe.

## Befunde

* **Befund:** Mit ‚für behaltene Ankunft‘ haftet der Versicherer nur, wenn das Schiff total verloren, abandonniert (gegen die volle Summe dem Versicherer überlassen) oder vor dem Ziel nach einem Unfall verkauft wird, weil es nicht reparierbar oder nicht reparaturwürdig ist; bei Gütern nur, wenn sie infolge eines Unfalls nicht ankommen. Angekommene Güter sind nicht gedeckt (`schiff_850`, `gueter_850`). Die Beiträge zur großen Haverei (gemeinsam getragene Schäden) und die Rettungskosten zahlt er dabei nie.
* **Befund:** ‚Frei von Beschädigung (oder Bruch) außer im Strandungsfall‘: Schäden durch Beschädigung zahlt der Versicherer nur nach Strandung (auf Grund gelaufen) oder gleichgestelltem Unfall, nur für dessen Folgen und nur über drei Prozent. Was ohne Beschädigung entsteht, bleibt gedeckt, ebenso Schäden durch Beschuss, durch Feuer ohne Selbstentzündung und durch dessen Löschung (`strandungsfall_851`, `sonstiger_und_feuer_851`).
* **Befund:** Nach der Definition ist es keine Strandung, wenn das Schiff bloß mit gewöhnlichen Manövern wieder flott wird und keinen erheblichen Schaden erlitten hat (`strandung_853_beispiele`).

## Nicht modelliert

* Die Höhe des Ersatzes (§§ 858 ff) und die Franchise des § 845 im Einzelnen.
* Allgemeine Seeversicherungsbedingungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 850 bis 853 UGB (Seeversicherung: behaltene Ankunft, frei von Beschädigung oder Bruch außer im Strandungsfall) | `schiff_850`, `gueter_850`, `strandungsfall_851`, `strandung_853_beispiele`

namespace AustrianLawLean.UGB.SeeversicherungKlauseln

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.SeeversicherungAbrechnung (ueberschreitetFranchise)
open AustrianLawLean.UGB.SeeversicherungHavereiLast (Posten834)

/-- Wirkung einer Vertragsklausel auf die Haftung des Versicherers. -/
inductive Deckung where
  /-- Die Klausel nimmt dem Versicherer die Haftung. -/
  | befreit
  /-- Die Klausel nimmt sie nicht; ob er haftet, richtet sich nach den übrigen Vorschriften. -/
  | nichtBefreit
  | offen
  deriving DecidableEq, Repr

/-- Aus ‚der Versicherer ist frei‘ wird die Wirkung. -/
def Deckung.ausBefreiung : Wertung → Deckung
  | .ja => .befreit
  | .nein => .nichtBefreit
  | .offen => .offen

/-! ## ‚Für behaltene Ankunft‘ (§ 850) -/

/-- § 850 Abs 1: Mit der Klausel ‚für behaltene Ankunft‘ endet die Gefahr für den Versicherer schon, wenn das Schiff im Bestimmungshafen am gebräuchlichen oder gehörigen Platz den Anker hat fallen lassen oder befestigt ist. ‚offen‘: Abs 1 sagt nur, wann die Gefahr früher endet; über das Ende in anderen Fällen sagt er nichts.

@key 10001702/p850/abs1 -/
def gefahrEndet850 (imBestimmungshafen amGebraeuchlichenOderGehoerigenPlatz ankerGefallen befestigt : Wertung) : Wertung :=
  if Wertung.und imBestimmungshafen (Wertung.und amGebraeuchlichenOderGehoerigenPlatz (Wertung.oder ankerGefallen befestigt)) = .ja
  then .ja else .offen

/-- Der Verkauf des Schiffes nach § 850 Abs 2 Z 1: infolge eines Unfalls, vor Erreichen des Bestimmungshafens, wegen Reparaturunfähigkeit oder Reparaturunwürdigkeit. -/
structure Schiffsverkauf850 where
  verkauft : Wertung
  infolgeUnfall : Wertung
  vorErreichenDesHafens : Wertung
  wegenReparaturunfaehigkeit : Wertung
  wegenReparaturunwuerdigkeit : Wertung
  deriving DecidableEq, Repr

/-- § 850 Abs 2 Satz 1 und Z 1: Bei der Schiffsversicherung haftet der Versicherer nur bei Totalverlust, Abandon (Überlassung des Schiffes an den Versicherer gegen die volle Summe, § 861) oder bei einem solchen Verkauf.

@key 10001702/p850/abs2/satz1
@key 10001702/p850/abs2/z1 -/
def schiff850 (totalverlust abandonniert : Wertung) (v : Schiffsverkauf850) : Deckung :=
  Deckung.ausBefreiung (Wertung.oder totalverlust (Wertung.oder abandonniert
    (Wertung.und v.verkauft (Wertung.und v.infolgeUnfall (Wertung.und v.vorErreichenDesHafens
      (Wertung.oder v.wegenReparaturunfaehigkeit v.wegenReparaturunwuerdigkeit)))))).nicht

/-- § 850 Abs 2 Z 2 Satz 1: Bei der Güterversicherung haftet der Versicherer für den Teil der Güter, der infolge eines Unfalls den Bestimmungshafen nicht erreicht (insbesondere wenn er vor Erreichen infolge eines Unfalls verkauft wird). Die Eingaben beziehen sich auf diesen Teil; kommt er an, haftet der Versicherer für ihn nicht (‚nur‘).

@key 10001702/p850/abs2/z2/satz1 -/
def gueter850 (erreichtBestimmungshafen infolgeUnfall vorHafenInfolgeUnfallVerkauft : Wertung) : Deckung :=
  Deckung.ausBefreiung (Wertung.oder (Wertung.und erreichtBestimmungshafen.nicht infolgeUnfall) vorHafenInfolgeUnfallVerkauft).nicht

/-- § 850 Abs 2 Z 2 Satz 2: Erreichen die Güter den Bestimmungshafen, haftet der Versicherer weder für eine Beschädigung noch für einen Verlust als deren Folge. ‚offen‘: Für nicht angekommene Güter sagt der Satz nichts.

@key 10001702/p850/abs2/z2/satz2 -/
def beschaedigungAngekommener850 (gueterErreichenHafen : Wertung) : Deckung :=
  if gueterErreichenHafen = .ja then .befreit else .offen

/-! ## Die in § 834 genannten Beiträge, Aufopferungen und Kosten -/

/-- Die Klauseln dieses Moduls. -/
inductive Klausel where
  | behalteneAnkunft
  | freiVonBeschaedigungAusserStrandung
  | freiVonBruchAusserStrandung
  deriving DecidableEq, Repr

/-- § 850 Abs 3: Bei ‚für behaltene Ankunft‘ trägt der Versicherer die Posten des § 834 in keinem Fall. §§ 851 Abs 3 Satz 2, 852: Bei den beiden anderen Klauseln bleiben Nr. 1, 2 und 4 immer, Nr. 3 nur, wenn zur Abwendung eines ihm zur Last fallenden Verlustes verausgabt (`zurAbwendungEigenenVerlustes`, nur für Nr. 3 von Bedeutung). ‚nichtBefreit‘ heißt nur, dass die Klausel nicht befreit; ob der Posten überhaupt zur Last fällt, sagt § 834 (`SeeversicherungHavereiLast.traegt834`).

@key 10001702/p850/abs3
@key 10001702/p851/abs3/satz2 -/
def posten834Frei (k : Klausel) (p : Posten834) (zurAbwendungEigenenVerlustes : Wertung) : Deckung :=
  match k with
  | .behalteneAnkunft => .befreit
  | _ =>
    match p with
    | .rettungskosten _ _ _ => Deckung.ausBefreiung zurAbwendungEigenenVerlustes.nicht
    | _ => .nichtBefreit

/-! ## Strandungsfall (§§ 851 Abs 1 Satz 2 und 853) -/

/-- Ein Ereignis am Schiff oder Leichterfahrzeug (Boot zum Umladen), in dem sich die Güter befanden. -/
inductive Seeunfall where
  | kentern
  | sinken
  | zerbrechenDesRumpfes
  | scheitern
  /-- Ein anderer Seeunfall; gleichgestellt, wenn das Fahrzeug durch ihn reparaturunfähig geworden ist. -/
  | anderer (reparaturunfaehigGeworden : Wertung)
  deriving DecidableEq, Repr

/-- § 851 Abs 1 Satz 2: Kentern, Sinken, Zerbrechen des Rumpfes, Scheitern und jeder Seeunfall, durch den das Fahrzeug reparaturunfähig geworden ist, stehen der Strandung gleich. Die Aufzählung ist abschließend.

@key 10001702/p851/abs1/satz2 -/
def strandungGleich : Seeunfall → Wertung
  | .anderer r => r
  | _ => .ja

/-- Der Sachverhalt einer Grundberührung (§ 853). -/
structure Festgeraten where
  aufGrundFestgeraten : Wertung
  unterNichtGewoehnlichenVerhaeltnissen : Wertung
  wiederFlott : Wertung
  nurUnterUngewoehnlichenMassregeln : Wertung
  durchUngewoehnlichHoheFlut : Wertung
  /-- Flott ausschließlich durch gewöhnliche Maßregeln wie Winden auf den Anker oder Backstellen der Segel. -/
  ausschliesslichGewoehnlicheMassregeln : Wertung
  /-- Erheblicher Schaden am Schiffskörper durch das Festgeraten, bevor es wieder flott wurde. -/
  erheblicherSchadenDurchFestgeraten : Wertung
  deriving DecidableEq, Repr

/-- § 853: Strandung ist das Festgeraten unter nicht gewöhnlichen Verhältnissen, wenn das Schiff nicht wieder flott wird, oder wieder flott wird, aber nur mit ungewöhnlichen Maßregeln oder ungewöhnlich hoher Flut (nicht ausschließlich mit gewöhnlichen, Z 1) oder erst nach erheblichem Rumpfschaden (Z 2). Definition: Fehlt eine Voraussetzung, ist es keine Strandung im Sinne der §§ 851, 852.

@key 10001702/p853/t1/satz1
@key 10001702/p853/z1
@key 10001702/p853/z2 -/
def strandung853 (f : Festgeraten) : Wertung :=
  Wertung.und f.aufGrundFestgeraten (Wertung.und f.unterNichtGewoehnlichenVerhaeltnissen
    (Wertung.oder f.wiederFlott.nicht
      (Wertung.oder
        (Wertung.und (Wertung.oder f.nurUnterUngewoehnlichenMassregeln f.durchUngewoehnlichHoheFlut)
          f.ausschliesslichGewoehnlicheMassregeln.nicht)
        f.erheblicherSchadenDurchFestgeraten)))

/-! ## ‚Frei von Beschädigung‘ und ‚frei von Bruch außer im Strandungsfall‘ (§§ 851, 852) -/

/-- Wodurch die Beschädigung entstanden ist (§ 851 Abs 4). -/
inductive Ursache where
  | feuer (selbstentzuendung : Wertung)
  | loeschung (desSelbstentzuendetenFeuers : Wertung)
  | beschiessen
  | andere
  deriving DecidableEq, Repr

/-- § 851 Abs 4: Feuer ohne Selbstentzündung, die Löschung eines solchen Feuers und Beschießen gelten nicht als Beschädigung, von der die Klausel befreit.

@key 10001702/p851/abs4 -/
def feuerOderBeschiessen : Ursache → Wertung
  | .feuer s => s.nicht
  | .loeschung s => s.nicht
  | .beschiessen => .ja
  | .andere => .nein

/-- § 851 Abs 2 Satz 2: Kann die Beschädigung möglicherweise Folge des Unfalls sein, wird vermutet, dass sie es ist; die Vermutung kann widerlegt werden. Kann sie es nicht sein, ist sie es nicht.

@key 10001702/p851/abs2/satz2 -/
def folgeDesUnfalls (moeglicherweiseFolge gegenteilBewiesen : Wertung) : Wertung :=
  Wertung.und moeglicherweiseFolge gegenteilBewiesen.nicht

/-- Ein Schaden unter der Klausel. `schadenDerArt`: Er entsteht aus einer Beschädigung (§ 851) oder, bei der Bruchklausel (§ 852), aus Bruch, gleich ob Wertverringerung oder gänzlicher oder teilweiser Verlust. -/
structure Schaden851 where
  schadenDerArt : Wertung
  ursache : Ursache
  /-- Strandung (§ 853) oder gleichgestellter Seeunfall ist eingetreten. -/
  strandungsfall : Wertung
  moeglicherweiseFolge : Wertung
  gegenteilBewiesen : Wertung
  /-- Die Beschädigung durch diesen Unfall insgesamt, ohne die Ermittlungskosten. -/
  beschaedigungCent : Nat
  versicherungswertCent : Nat
  deriving DecidableEq, Repr

/-- §§ 851, 852: Der Versicherer ist frei, wenn der Schaden aus einer Beschädigung (bzw. Bruch) entsteht, die nicht durch Feuer oder Beschießen verursacht ist, und nicht zugleich ein Strandungsfall eingetreten, die Beschädigung seine Folge und höher als drei Prozent ist. Für sonstigen Schaden haftet er wie ohne Klausel (Abs 3 Satz 1); bei der Bruchklausel nach § 852 ebenso. Die drei Prozent (`ueberschreitetFranchise` ohne Abrede; genau drei nicht) werden am Schaden des ganzen Unfalls gemessen, der zusammen einzugeben ist (Lesart); ob eine Abrede nach § 847 hier gilt, ist offengelassen.

@key 10001702/p851/abs1/satz1
@key 10001702/p851/abs2/satz1
@key 10001702/p851/abs3/satz1
@key 10001702/p852/t1 -/
def klauselBeschaedigung (s : Schaden851) : Deckung :=
  Deckung.ausBefreiung (Wertung.und s.schadenDerArt (Wertung.und (feuerOderBeschiessen s.ursache).nicht
    (Wertung.und s.strandungsfall (Wertung.und (folgeDesUnfalls s.moeglicherweiseFolge s.gegenteilBewiesen)
      (Wertung.ofBool (ueberschreitetFranchise none s.versicherungswertCent s.beschaedigungCent)))).nicht))

/-! ## Sätze -/

/-- **Befund (§ 850 Abs 1):** Die Gefahr endet mit Anker oder Befestigung am richtigen Platz im Bestimmungshafen; sonst sagt die Klausel nichts. -/
theorem behaltene_ankunft_850 :
    gefahrEndet850 .ja .ja .ja .nein = .ja ∧ gefahrEndet850 .ja .ja .nein .ja = .ja ∧
      gefahrEndet850 .ja .ja .nein .nein = .offen ∧ gefahrEndet850 .ja .nein .ja .ja = .offen ∧
      gefahrEndet850 .nein .ja .ja .ja = .offen := by decide

/-- Muster: Verkauf nach Unfall vor dem Hafen wegen Reparaturunfähigkeit. -/
def musterVerkauf : Schiffsverkauf850 := ⟨.ja, .ja, .ja, .ja, .nein⟩

/-- **Befund (§ 850 Abs 2 Z 1):** Beim Schiff nur Totalverlust, Abandon oder Verkauf vor dem Bestimmungshafen; der Verkauf nach dem Erreichen genügt nicht. -/
theorem schiff_850 :
    schiff850 .ja .nein ⟨.nein, .nein, .nein, .nein, .nein⟩ = .nichtBefreit ∧
      schiff850 .nein .ja ⟨.nein, .nein, .nein, .nein, .nein⟩ = .nichtBefreit ∧
      schiff850 .nein .nein musterVerkauf = .nichtBefreit ∧
      schiff850 .nein .nein { musterVerkauf with wegenReparaturunfaehigkeit := .nein, wegenReparaturunwuerdigkeit := .ja } = .nichtBefreit ∧
      schiff850 .nein .nein { musterVerkauf with vorErreichenDesHafens := .nein } = .befreit ∧
      schiff850 .nein .nein { musterVerkauf with infolgeUnfall := .nein } = .befreit ∧
      schiff850 .nein .nein { musterVerkauf with verkauft := .nein } = .befreit ∧
      schiff850 .nein .nein { musterVerkauf with wegenReparaturunfaehigkeit := .nein } = .befreit ∧
      schiff850 .nein .nein { musterVerkauf with vorErreichenDesHafens := .offen } = .offen := by decide

/-- **Befund (§ 850 Abs 2 Z 2):** Für angekommene Güter haftet der Versicherer nicht, für nicht angekommene nur bei Unfall (oder Verkauf infolge Unfalls). -/
theorem gueter_850 :
    gueter850 .ja .ja .nein = .befreit ∧ gueter850 .nein .ja .nein = .nichtBefreit ∧ gueter850 .nein .nein .nein = .befreit ∧
      gueter850 .offen .nein .ja = .nichtBefreit ∧ gueter850 .offen .ja .nein = .offen ∧
      beschaedigungAngekommener850 .ja = .befreit ∧ beschaedigungAngekommener850 .nein = .offen := by decide

/-- **Befund (§ 850 Abs 2 Z 2):** Sind die Güter angekommen und nicht vorher verkauft worden, sagen beide Sätze dasselbe: befreit. -/
theorem angekommene_850_ohne_verkauf (i v : Wertung) (hv : v = .nein) :
    gueter850 .ja i v = beschaedigungAngekommener850 .ja := by
  subst hv; cases i <;> decide

/-- **Befund (§§ 850 Abs 3, 851 Abs 3):** Unter ‚behaltene Ankunft‘ nie; unter den anderen Klauseln Nr. 1, 2, 4 immer, Nr. 3 nur zur Abwendung eines eigenen Verlusts. -/
theorem posten_834 (p : Posten834) (z : Wertung) : posten834Frei .behalteneAnkunft p z = .befreit ∧
    posten834Frei .freiVonBeschaedigungAusserStrandung (.beitragGrosseHaverei false) .nein = .nichtBefreit ∧
    posten834Frei .freiVonBruchAusserStrandung (.aufopferungOhneLadung .ja) .nein = .nichtBefreit ∧
    posten834Frei .freiVonBeschaedigungAusserStrandung (.ermittlungskosten .ja) .nein = .nichtBefreit ∧
    posten834Frei .freiVonBeschaedigungAusserStrandung (.rettungskosten .ja .ja true) .ja = .nichtBefreit ∧
    posten834Frei .freiVonBeschaedigungAusserStrandung (.rettungskosten .ja .ja true) .nein = .befreit ∧
    posten834Frei .freiVonBruchAusserStrandung (.rettungskosten .ja .ja true) .offen = .offen := by
  refine ⟨rfl, ?_⟩; decide

/-- Muster: eine Beschädigung von 5 % ohne Unfall. -/
def musterSchaden : Schaden851 := ⟨.ja, .andere, .nein, .ja, .nein, 500000, 10000000⟩

/-- **Befund (§ 851 Abs 1, 2):** Ohne Strandungsfall keine Haftung für die Beschädigung; mit ihm nur für die Folgen über drei Prozent (genau drei nicht). -/
theorem strandungsfall_851 :
    klauselBeschaedigung musterSchaden = .befreit ∧
      klauselBeschaedigung { musterSchaden with strandungsfall := .ja } = .nichtBefreit ∧
      klauselBeschaedigung { musterSchaden with strandungsfall := .ja, beschaedigungCent := 300000 } = .befreit ∧
      klauselBeschaedigung { musterSchaden with strandungsfall := .ja, beschaedigungCent := 300001 } = .nichtBefreit ∧
      klauselBeschaedigung { musterSchaden with strandungsfall := .ja, moeglicherweiseFolge := .nein } = .befreit ∧
      klauselBeschaedigung { musterSchaden with strandungsfall := .ja, gegenteilBewiesen := .ja } = .befreit ∧
      klauselBeschaedigung { musterSchaden with strandungsfall := .ja, moeglicherweiseFolge := .offen } = .offen ∧
      klauselBeschaedigung { musterSchaden with strandungsfall := .offen } = .offen := by decide

/-- **Befund (§ 851 Abs 3, 4):** Schaden ohne Beschädigung und Schaden durch Feuer oder Beschießen befreit die Klausel nie. -/
theorem sonstiger_und_feuer_851 :
    klauselBeschaedigung { musterSchaden with schadenDerArt := .nein } = .nichtBefreit ∧
      klauselBeschaedigung { musterSchaden with ursache := .beschiessen } = .nichtBefreit ∧
      klauselBeschaedigung { musterSchaden with ursache := .feuer .nein } = .nichtBefreit ∧
      klauselBeschaedigung { musterSchaden with ursache := .loeschung .nein } = .nichtBefreit ∧
      klauselBeschaedigung { musterSchaden with ursache := .feuer .ja } = .befreit ∧
      klauselBeschaedigung { musterSchaden with ursache := .loeschung .ja } = .befreit ∧
      klauselBeschaedigung { musterSchaden with ursache := .feuer .offen } = .offen := by decide

/-- **Befund (§ 851 Abs 1 Satz 2):** Die vier Unfälle stehen gleich, ein anderer nur bei Reparaturunfähigkeit. -/
theorem gleichgestellte_851 :
    strandungGleich .kentern = .ja ∧ strandungGleich .sinken = .ja ∧ strandungGleich .zerbrechenDesRumpfes = .ja ∧
      strandungGleich .scheitern = .ja ∧ strandungGleich (.anderer .ja) = .ja ∧ strandungGleich (.anderer .nein) = .nein ∧
      strandungGleich (.anderer .offen) = .offen := by decide

/-- Muster: auf Grund, unter ungewöhnlichen Verhältnissen, nicht mehr flott. -/
def musterFestgeraten : Festgeraten := ⟨.ja, .ja, .nein, .nein, .nein, .nein, .nein⟩

/-- **Befund (§ 853):** Nicht wieder flott ist Strandung; wieder flott nur mit Z 1 oder Z 2. -/
theorem strandung_853_beispiele :
    strandung853 musterFestgeraten = .ja ∧
      strandung853 { musterFestgeraten with aufGrundFestgeraten := .nein } = .nein ∧
      strandung853 { musterFestgeraten with unterNichtGewoehnlichenVerhaeltnissen := .nein } = .nein ∧
      strandung853 { musterFestgeraten with wiederFlott := .ja } = .nein ∧
      strandung853 { musterFestgeraten with wiederFlott := .ja, nurUnterUngewoehnlichenMassregeln := .ja } = .ja ∧
      strandung853 { musterFestgeraten with wiederFlott := .ja, durchUngewoehnlichHoheFlut := .ja } = .ja ∧
      strandung853 { musterFestgeraten with wiederFlott := .ja, durchUngewoehnlichHoheFlut := .ja, ausschliesslichGewoehnlicheMassregeln := .ja } = .nein ∧
      strandung853 { musterFestgeraten with wiederFlott := .ja, erheblicherSchadenDurchFestgeraten := .ja } = .ja ∧
      strandung853 { musterFestgeraten with wiederFlott := .offen } = .offen := by decide

end AustrianLawLean.UGB.SeeversicherungKlauseln
