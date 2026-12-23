import AustrianLawLean.Grundlagen.Wertung

/-!
# Nachtschwerarbeitsgesetz: Nachtschwerarbeitsmonat, Beitrag und Bundesersatz (Art. XI NSchG)

Quelle: Nachtschwerarbeitsgesetz (NSchG), BGBl. Nr. 354/1981, Gesetzesnummer 10008502, RIS, Fassung vom 13. Dezember 2026,
CC BY 4.0. Art. XI gilt in dieser Fassung seit 1. Jänner 2013 (`NOR40144608`), Art. XIII seit 1. Juli 2025
(`NOR40269809`); kein späterer Fassungsbeginn kundgemacht (Abfrage mit `--datum 2028-01-01`).

* **Art. XI Abs. 3 NSchG** (`NOR40144608`): „Zur Deckung des Aufwandes des Bundes nach Abs. 2 haben die Dienstgeber für jeden
  von ihnen im Sinne des Art. VII Abs. 2 oder 4, einer Verordnung nach Art. VII Abs. 3 oder eines Kollektivvertrages gemäß
  Art. VII Abs. 6 sowie des Art. XI Abs. 6 beschäftigten Dienstnehmer für jeden Nachtschwerarbeitsmonat (Abs. 6) einen
  gesonderten Beitrag (Nachtschwerarbeits-Beitrag) im Ausmaß von 2 vH der allgemeinen Beitragsgrundlage in der nach dem
  Allgemeinen Sozialversicherungsgesetz geregelten Pensionsversicherung zu leisten. Dieser Beitrag ist auch von den
  Sonderzahlungen im Sinne des § 54 des Allgemeinen Sozialversicherungsgesetzes zu entrichten.“
* **Art. XI Abs. 2 NSchG** (`NOR40144608`), Satz 2: „Der Bund ersetzt den Pensionsversicherungsträgern diese Aufwendungen,
  höchstens jedoch 110 vH des Aufwandes für Sonderruhegeld.“ (Satz 1: „Als Aufwendungen nach Abs. 1 sind hiebei der Aufwand
  für Sonderruhegeld, der Beitrag für die Krankenversicherung der Empfänger von Sonderruhegeld und die Leistungen der
  Gesundheitsvorsorge gemäß Art. IX zu erfassen.“)
* **Art. XI Abs. 5 NSchG** (`NOR40144608`), Sätze 1 und 2: „Der Bundesminister für soziale Verwaltung hat im Einvernehmen mit dem
  Bundesminister für Finanzen den im Abs. 3 genannten Hundertsatz unter Bedachtnahme auf die Ergebnisse der gesonderten
  Erfolgsrechnungen gemäß Abs. 1 – ausgenommen die für das Geschäftsjahr 1981 – durch Verordnung so zu ändern, daß der
  Nachtschwerarbeits-Beitrag 75 vH der Ersatzleistung des Bundes voraussichtlich deckt. Änderungen dieses Hundertsatzes um
  weniger als fünf Prozentpunkte bleiben hiebei außer Betracht.“
* **Art. XI Abs. 6 NSchG** (`NOR40144608`): „Ein Nachtschwerarbeitsmonat liegt vor, wenn ein in der Pensionsversicherung nach
  dem Allgemeinen Sozialversicherungsgesetz pflichtversicherter Dienstnehmer innerhalb eines Kalendermonates an mindestens
  sechs Arbeitstagen Nachtschwerarbeit im Sinne des Art. VII Abs. 2 oder 4, einer Verordnung nach Abs. 3 oder eines
  Kollektivvertrages gemäß Art. VII Abs. 6 erbringt; erbringt der Dienstnehmer innerhalb eines Kalendermonates an weniger als
  sechs Arbeitstagen Nachtschwerarbeit, so gilt dieser Kalendermonat als Nachtschwerarbeitsmonat, wenn der Dienstnehmer in
  diesem Kalendermonat und in dem unmittelbar vorangegangenen Kalendermonat wenigstens an zwölf Arbeitstagen bzw. in diesem
  Kalendermonat und in den zwei unmittelbar vorangegangenen Kalendermonaten wenigstens an 18 Arbeitstagen bzw. bei
  Durchrechnung der Normalarbeitszeit im Rahmen eines Durchrechnungszeitraumes von mehr als drei Monaten in diesem Kalendermonat
  und in den fünf unmittelbar vorangegangenen Kalendermonaten wenigstens an 36 Arbeitstagen Nachtschwerarbeit erbracht hat.
  Arbeitsunterbrechungen bleiben hiebei außer Betracht, solange die Pflichtversicherung in der Pensionsversicherung weiterbesteht.
  Ein Nachtschwerarbeitsmonat liegt auch dann vor, wenn die im Kalendermonat erforderlichen und sich aus der für den
  Dienstnehmer maßgeblichen Arbeitszeiteinteilung ergebenden sechs Nachtschwerarbeitstage nur deswegen nicht erreicht werden,
  weil diese Arbeit nicht am Ersten des Kalendermonates begonnen bzw. am Letzten des Kalendermonates geendet hat.“
* **Art. XIII Abs. 12 NSchG** (`NOR40269809`): „Art. XI Abs. 5 ist in den Kalenderjahren 1997 bis 2011 und in den Kalenderjahren
  2017 sowie 2020 bis 2025 nicht anzuwenden.“
* **Art. VIII Abs. 1 und 2 NSchG** (`NOR40144606`, seit 1. Jänner 2013): „(1) Die Dienstgeber haben jeden von ihnen beschäftigten
  Dienstnehmer, der Nachtschwerarbeit im Sinne des Art. VII Abs. 2 oder 4, […] leistet, gesondert zu melden. (2) Für die
  Meldepflicht gelten die Bestimmungen des Allgemeinen Sozialversicherungsgesetzes über die Meldungen und Auskunftspflicht mit
  der Maßgabe, daß a) die Meldungen auf dem hiefür vorgesehenen Vordruck zu erstatten sind und b) die im § 33 Abs. 1 des
  Allgemeinen Sozialversicherungsgesetzes festgesetzte Frist von drei Tagen erst nach dem Ende des Kalendermonates, in dem die
  Nachtschwerarbeit geleistet worden ist, zu laufen beginnt.“
* **§ 33 Abs. 1 ASVG** (`NOR40269755`, Fassung vom 13. Dezember 2026): „Die Dienstgeber haben jede von ihnen beschäftigte, nach
  diesem Bundesgesetz in der Krankenversicherung pflichtversicherte Person (Vollversicherte und Teilversicherte) vor
  Arbeitsantritt beim zuständigen Krankenversicherungsträger anzumelden und binnen sieben Tagen nach dem Ende der
  Pflichtversicherung abzumelden.“

* **Verordnung BGBl. II Nr. 373/2019** (Gesetzesnummer 20010831, `NOR40219506`, gelesen am 22. 12. 2026), Art. 1:
  „Der Nachtschwerarbeits-Beitrag wird ab Beginn des Beitragszeitraumes Jänner 2020 mit 3,8 % der im Art. XI Abs. 3 NSchG
  genannten Beitragsgrundlagen festgesetzt.“
* **Verordnung BGBl. II Nr. 348/2012** (Gesetzesnummer 20008031, `NOR40142923`): „Der Nachtschwerarbeits-Beitrag wird ab Beginn des Beitragszeitraumes Jänner 2013 mit
  3,7 % der im Art. XI Abs. 3 NSchG genannten Beitragsgrundlagen festgesetzt.“
* **Verordnung BGBl. II Nr. 444/2015** (Gesetzesnummer 20009422, `NOR40177674`): „Der Nachtschwerarbeits-Beitrag wird ab Beginn des Beitragszeitraumes Jänner 2016 mit
  3,4 % der im Art. XI Abs. 3 NSchG genannten Beitragsgrundlagen festgesetzt.“

## Spannungen

### Die Sätze der Verordnungen gegen die Schwelle von fünf Prozentpunkten
**Art:** Wortlaut gegen Verordnungspraxis

**Wortlaut:** Art. XI Abs. 5 Satz 2 NSchG: „Änderungen dieses Hundertsatzes um weniger als fünf Prozentpunkte bleiben hiebei außer Betracht.“ (wortgleich
in der Fassung zum 1. 1. 2000).

**Praxis:** Die Verordnungen setzen 3,7 vH (ab 2013), 3,4 vH (ab 2016) und 3,8 vH (ab 2020). Jeder Schritt (2 auf 3,7, 3,7 auf 3,4, 3,4 auf 3,8) liegt weit unter
fünf Prozentpunkten.

**Modell:** Das Modell führt die Sätze der Verordnungen als geltend an und entscheidet nichts über ihre Gültigkeit; `aenderungBeachtlich` rechnet nur den
Wortlaut (in Zehntelpunkten) und zeigt die Spannung (`verordnungen_unter_fuenf_punkten`). Eine Entscheidung dazu wurde nicht gefunden.

## Rechtsprechung

Abgefragt (RIS, Justiz und Vwgh, 13. 12. 2026): `NSchG ArtXI`; Treffer nur bei Justiz.

* **OGH RS0153231** (10ObS60/26k, 20. 10. 2026; `ECLI:AT:OGH0002:2026:RS0153231`): »Bei der Ermittlung von Schwerarbeitsmonaten
  iSd § 1 Abs 1 Z 1 SchwerarbeitsV ist Art XI Abs 6 NSchG nicht analog heranzuziehen.« Der Rechtssatz betrifft die
  Schwerarbeitsmonate der Schwerarbeitsverordnung, nicht den Nachtschwerarbeitsmonat des Art. XI Abs. 6. Das Modell wendet
  Abs 6 nur auf den Nachtschwerarbeitsmonat an (Abgrenzung, kein eigener Satz).

## Befunde

* **Jede Zahl auf beiden Seiten (`nsm_grenzen`):** Sechs Nachtschwerarbeitstage im Kalendermonat genügen, fünf allein nicht;
  fünf und sieben im Vormonat (zusammen zwölf) genügen, fünf und sechs nicht; 18 Tage in drei Monaten genügen, 17 nicht; 36
  Tage in sechs Monaten genügen als eigene Regel nur bei Durchrechnung von mehr als drei Monaten
  (`nsm_sechs_monate_braucht_durchrechnung`).
* **Mehr Tage zählen nie weniger (`nsm_monoton`):** Für jede Verteilung der Nachtschwerarbeitstage und jede Durchrechnung gilt:
  Wird in keinem der sechs Monate weniger geleistet, bleibt ein Nachtschwerarbeitsmonat einer (nach der zweiten Lesart von
  „bzw.“ ebenso: `nsm_jeModell_monoton`).
* **„bzw.“: zwei Lesarten (`nachtschwerarbeitsmonatW`, `nsm_lesarten_ohne_durchrechnung_gleich`):** Ohne Durchrechnung über mehr als
  drei Monate stimmen sie überein. Bei Durchrechnung kann die Antwort davon abhängen, ob die Zwölf- und die Achtzehn-Tage-Regel
  auch dann gelten (`nsm_lesarten_abweichung`); das Modell sagt dann `offen`. Ebenso `offen` statt `nein` bei einer
  Arbeitsunterbrechung (Abs 6 Satz 2, `nsm_unterbrechung_offen`).
* **Wortlaut: Auch ein Monat ohne einen Nachtschwerarbeitstag kann zählen (`nsm_null_tage_wortlaut`, Lesart):** Nach dem
  Wortlaut von Abs 6 Satz 1 zweiter Teil genügt für einen Monat mit weniger als sechs Tagen, auch mit null, dass „in diesem
  Kalendermonat und in dem unmittelbar vorangegangenen Kalendermonat“ zusammen wenigstens zwölf Tage Nachtschwerarbeit
  erbracht wurden. Das Modell folgt dem Wortlaut; eine Entscheidung dazu wurde nicht gefunden (Abfrage `NSchG ArtXI`).
* **Der geltende Satz ist 3,8 vH, nicht die 2 vH des Wortlauts (`beitrag_geltend_beispiel`):** Die Verordnung BGBl. II
  Nr. 373/2019 setzt ihn ab dem Beitragszeitraum Jänner 2020 fest (`satzVerordnung2020`); davor galten 3,4 vH (ab 2016) und 3,7 vH (ab 2013) (`regime`). Das Modell gibt den Beitrag in
  Tausendstelcent an (`beitragTausendstelCent`), um keine Rundung zu erfinden; die Rundung eines Beitrags auf Cent steht im Gesetz nicht. Art. XI
  Abs. 3 begründet ihn „für jeden Nachtschwerarbeitsmonat“; zu anderen Monaten sagt Abs 3 nichts (`beitragMonat` liefert dort
  `none`, ausgewiesen).
* **Jahre ohne Anpassung durch Verordnung (`abs5_gesperrt_jahre`, `verordnungen_in_offenen_jahren`):** Art. XIII Abs. 12 schließt Art. XI Abs. 5 in den Jahren 1997
  bis 2011, 2017 und 2020 bis 2025 aus. Gelesen als das Jahr, in dem die Verordnung erlassen wird (Lesart): Die drei Verordnungen ergingen 2012, 2015 und 2019,
  nicht gesperrten Jahren. Die andere Lesart (Jahr, für das der Satz gilt) spräche gegen die Verordnung von 2019, denn 2020 ist gesperrt. Die Abfrage nach dem
  Titel der Verordnung am 23. 12. 2026 ergab keine spätere als BGBl. II Nr. 373/2019; das Modell nimmt ihren Satz als geltend an.
* **Ersatz des Bundes (`ersatz_voll_gdw`, `ersatz_mindestens_sonderruhegeld`):** Alle Aufwendungen werden genau dann ersetzt, wenn
  sie 110 vH des Aufwands für Sonderruhegeld nicht übersteigen; soweit die Aufwendungen den Sonderruhegeldaufwand enthalten,
  wird dieser immer ganz ersetzt.
* **Meldefrist nach Art. VIII Abs. 2 lit. b (kein Lean-Satz):** Die Bestimmung verweist auf „die im § 33 Abs. 1 des Allgemeinen
  Sozialversicherungsgesetzes festgesetzte Frist von drei Tagen“. In den gelesenen Fassungen des § 33 Abs. 1 ASVG
  (`NOR40088141`, `NOR40181329`, `NOR40269755`) steht keine Frist von drei Tagen (gelesen am 13. 12. 2026). Ältere Fassungen,
  auch die zur Zeit der Erlassung des Art. VIII, die Fassungen 2019 bis zur letzten und Übergangsbestimmungen des ASVG sind
  nicht geprüft. Das Modell nennt deshalb keine Frist.

## Nicht modelliert

* **Arbeitstage:** Das Modell nimmt die Zahl der Nachtschwerarbeitstage je Kalendermonat als Eingabe. Was ein „Arbeitstag“
  ist und wie Schichten über Mitternacht zählen, bestimmt der Aufrufer (Ergebnis von `Begriffe.nachtschwerarbeit` je Tag).
* **Pflichtversicherung in der Pensionsversicherung** (Abs 6 Satz 1): Eingabe `pflichtversichert`; ihr Fortbestehen
  bei Arbeitsunterbrechungen (Abs 6 Satz 2) ist nicht geprüft.
* **Zeitliche Geltung** (`regime`): Art. XI Abs. 6 in dieser Fassung gilt nach Art. XIV Abs. 7 (RIS, Fassung vom 13. Dezember 2026) seit 1. Jänner 2013; frühere
  Monate und Beiträge sind nicht modelliert (`nachtschwerarbeitsmonatIm` und `beitragImZeitraum` geben `none`; `nachtschwerarbeitsmonat`, `beitragMonat` und
  `beitragTausendstelCent` sind Bausteine der geltenden Regel). Die freiwillige Beitragsleistung nach Art. XIII Abs. 11 und die Gleichstellung früherer
  Beitragsmonate (Art. XIII Abs. 6, 8, 13) sind nicht modelliert.
* **Meldungen:** Die Frist der laufenden Meldung (Art. VIII Abs. 2 lit. b, siehe Befunde) und die Erstmeldungen nach Art. XIII
  Abs. 5 und 9 (bis 31. Oktober 1981 bzw. 30. April 1993, erledigt).
* **Beitragssätze vor Jänner 2013:** Eine Verordnung dafür wurde nicht gefunden (Titelsuche im RIS am 23. 12. 2026); das Modell gibt für diese Zeit nichts
  (`regime`).
* **Allgemeine Beitragsgrundlage und Höchstbeitragsgrundlage:** Der Beitrag wird von der Grundlage gerechnet, die der Aufrufer
  angibt; ob und wie das Gesetz die Grundlage nach oben begrenzt (ASVG), ist nicht gelesen. Die Verordnung nach Art. XI Abs. 5
  und deren Wirkung (Beginn mit dem ersten Beitragszeitraum des folgenden Geschäftsjahres) sind nicht modelliert.
* **Abs 1, 4:** Erfolgsrechnung, Abfuhr der Beiträge an den Bund und Vergütung der Krankenversicherungsträger.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. XI, XIII Abs 12 NSchG, VO BGBl. II Nr. 348/2012, 444/2015, 373/2019, BVG BGBl. Nr. 832/1992, OGH RS0153231 | `nsm_monoton`, `nsm_grenzen`, `nsm_lesarten_abweichung`, `ersatz_voll_gdw`, `nschg_regime_grenzen`

namespace AustrianLawLean.NSchG.Monat

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Geltungsbeginn -/

/-- Die Regeln, die in einem Kalenderjahr gelten (Beitragszeiträume bzw. Stichtag). -/
structure Regime where
  /-- Art. XI Abs. 6 in der Fassung seit 1. 1. 2013 (Nachtschwerarbeitsmonat). -/
  monatsregel : Bool
  /-- Beitragssatz in Zehntel vH nach den Verordnungen; `none` vor 2013 (keine gefunden). -/
  satz : Option Nat
  /-- Die unterschiedlichen Altersgrenzen sind durch § 1 des BVG BGBl. Nr. 832/1992 gedeckt (bis 31. 12. 2033). -/
  altersgrenzenGedeckt : Bool
  deriving DecidableEq, Repr

/-- **Welche Regeln gelten im Kalenderjahr `jahr`?** Vor 1993 (Art. X in dieser Fassung) `none`. Sätze: 3,7 vH 2013 bis 2015, 3,4 vH 2016 bis 2019, 3,8 vH ab 2020. -/
def regime (jahr : Nat) : Option Regime :=
  if jahr < 1993 then none
  else some
    { monatsregel := decide (2013 ≤ jahr)
      satz := if jahr < 2013 then none else if jahr < 2016 then some 37 else if jahr < 2020 then some 34 else some 38
      altersgrenzenGedeckt := decide (jahr ≤ 2033) }

/-- Die Grenzjahre beidseitig. -/
theorem nschg_regime_grenzen :
    regime 1992 = none ∧ regime 1993 = some ⟨false, none, true⟩ ∧ regime 2012 = some ⟨false, none, true⟩ ∧
    regime 2013 = some ⟨true, some 37, true⟩ ∧ regime 2015 = some ⟨true, some 37, true⟩ ∧ regime 2016 = some ⟨true, some 34, true⟩ ∧
    regime 2019 = some ⟨true, some 34, true⟩ ∧ regime 2020 = some ⟨true, some 38, true⟩ ∧ regime 2033 = some ⟨true, some 38, true⟩ ∧
    regime 2034 = some ⟨true, some 38, false⟩ := by
  decide

/-! ## Art. XI Abs. 6: Nachtschwerarbeitsmonat -/

/-- Die Nachtschwerarbeitstage der letzten sechs Kalendermonate (Art. XI Abs. 6): `t0` im Kalendermonat selbst, `t1` im
    unmittelbar vorangegangenen, bis `t5` fünf Monate davor. Pflichtfelder, keine Voreinstellung. -/
structure Tage where
  /-- Nachtschwerarbeitstage im Kalendermonat selbst. -/
  t0 : Nat
  /-- Nachtschwerarbeitstage im unmittelbar vorangegangenen Kalendermonat. -/
  t1 : Nat
  /-- Nachtschwerarbeitstage im zweiten vorangegangenen Kalendermonat. -/
  t2 : Nat
  /-- Nachtschwerarbeitstage im dritten vorangegangenen Kalendermonat. -/
  t3 : Nat
  /-- Nachtschwerarbeitstage im vierten vorangegangenen Kalendermonat. -/
  t4 : Nat
  /-- Nachtschwerarbeitstage im fünften vorangegangenen Kalendermonat. -/
  t5 : Nat
  deriving DecidableEq, Repr

/-- **Art. XI Abs. 6 (Lesart: „bzw.“ als Alternativen):** Ein Nachtschwerarbeitsmonat liegt vor, wenn der pflichtversicherte
    Dienstnehmer im Kalendermonat an mindestens sechs Arbeitstagen Nachtschwerarbeit erbringt (Satz 1 erster Teil); sonst, wenn
    er in diesem und dem vorangegangenen Monat wenigstens an zwölf, in diesem und den zwei vorangegangenen an 18 Tagen oder
    (nur bei Durchrechnung der Normalarbeitszeit über mehr als drei Monate) in diesem und den fünf vorangegangenen an 36 Tagen
    Nachtschwerarbeit erbracht hat (Satz 1 zweiter Teil). `randausfall`: Die sechs Tage werden nur deshalb nicht erreicht, weil
    die Arbeit nicht am Ersten begonnen oder am Letzten geendet hat (Satz 3); dann liegt ein Nachtschwerarbeitsmonat vor. Ob
    das „nur deswegen“ zutrifft, beurteilt der Aufrufer. Ohne einen einzigen Nachtschwerarbeitstag im Monat wirkt `randausfall`
    nicht (Lesart: „diese Arbeit“ muss im Monat begonnen oder geendet haben). -/
def nachtschwerarbeitsmonat (pflichtversichert durchrechnungUeberDreiMonate randausfall : Bool) (t : Tage) : Bool :=
  pflichtversichert &&
    (6 ≤ t.t0 || (randausfall && 0 < t.t0) || 12 ≤ t.t0 + t.t1 || 18 ≤ t.t0 + t.t1 + t.t2 ||
      (durchrechnungUeberDreiMonate && 36 ≤ t.t0 + t.t1 + t.t2 + t.t3 + t.t4 + t.t5))

/-- **Beispiele (Grenzen auf beiden Seiten, `nsm_grenzen`):** 6 Tage genügen, 5 nicht; 5 und 7 (zusammen 12) genügen, 5 und
    6 nicht; 5, 6 und 7 (zusammen 18) genügen, 5, 6 und 6 (17) nicht; ohne Pflichtversicherung nie; mit `randausfall` genügen auch
    5 Tage, ohne einen einzigen Tag im Monat hilft `randausfall` nicht. -/
theorem nsm_grenzen :
    nachtschwerarbeitsmonat true false false ⟨6, 0, 0, 0, 0, 0⟩ = true ∧
    nachtschwerarbeitsmonat true false false ⟨5, 0, 0, 0, 0, 0⟩ = false ∧
    nachtschwerarbeitsmonat true false false ⟨5, 7, 0, 0, 0, 0⟩ = true ∧
    nachtschwerarbeitsmonat true false false ⟨5, 6, 0, 0, 0, 0⟩ = false ∧
    nachtschwerarbeitsmonat true false false ⟨5, 6, 7, 0, 0, 0⟩ = true ∧
    nachtschwerarbeitsmonat true false false ⟨5, 6, 6, 0, 0, 0⟩ = false ∧
    nachtschwerarbeitsmonat false false false ⟨6, 0, 0, 0, 0, 0⟩ = false ∧
    nachtschwerarbeitsmonat true false true ⟨5, 0, 0, 0, 0, 0⟩ = true ∧
    nachtschwerarbeitsmonat true false true ⟨0, 0, 0, 0, 0, 0⟩ = false := by decide

/-- **Beispiele (36 Tage nur bei Durchrechnung, `nsm_sechs_monate_braucht_durchrechnung`):** Mit 5, 5, 5, 7, 7 und 7 Tagen
    (zusammen 36; die Zwölf-Tage- und die Achtzehn-Tage-Regel greifen nicht) ist der Monat bei Durchrechnung über mehr als
    drei Monate ein Nachtschwerarbeitsmonat, ohne Durchrechnung nicht; mit 35 Tagen auch bei Durchrechnung nicht. -/
theorem nsm_sechs_monate_braucht_durchrechnung :
    nachtschwerarbeitsmonat true true false ⟨5, 5, 5, 7, 7, 7⟩ = true ∧
    nachtschwerarbeitsmonat true false false ⟨5, 5, 5, 7, 7, 7⟩ = false ∧
    nachtschwerarbeitsmonat true true false ⟨5, 5, 5, 7, 7, 6⟩ = false := by decide

/-- **Beispiel (Wortlaut, `nsm_null_tage_wortlaut`, Lesart):** Ein Monat ganz ohne Nachtschwerarbeitstage zählt nach dem
    Wortlaut als Nachtschwerarbeitsmonat, wenn im Vormonat zwölf Tage geleistet wurden. -/
theorem nsm_null_tage_wortlaut : nachtschwerarbeitsmonat true false false ⟨0, 12, 0, 0, 0, 0⟩ = true := by decide

/-- **Satz (Monotonie, `nsm_monoton`):** Für jede Verteilung der Tage, jede Durchrechnung und jede Pflichtversicherung gilt:
    Wird in einem der sechs Kalendermonate mindestens so viel Nachtschwerarbeit geleistet wie zuvor, bleibt ein
    Nachtschwerarbeitsmonat einer. -/
theorem nsm_monoton (p d r : Bool) {t t' : Tage} (h0 : t.t0 ≤ t'.t0) (h1 : t.t1 ≤ t'.t1) (h2 : t.t2 ≤ t'.t2)
    (h3 : t.t3 ≤ t'.t3) (h4 : t.t4 ≤ t'.t4) (h5 : t.t5 ≤ t'.t5) :
    nachtschwerarbeitsmonat p d r t = true → nachtschwerarbeitsmonat p d r t' = true := by
  unfold nachtschwerarbeitsmonat
  cases p <;> cases d <;> cases r <;> simp <;> omega

/-- Die zweite Lesart von „bzw.“: Bei Durchrechnung über mehr als drei Monate tritt die 36-Tage-Regel an die Stelle der
    Zwölf- und der Achtzehn-Tage-Regel; ohne sie gelten die beiden. -/
def nachtschwerarbeitsmonatJeModell (pflichtversichert durchrechnungUeberDreiMonate randausfall : Bool) (t : Tage) : Bool :=
  pflichtversichert &&
    (6 ≤ t.t0 || (randausfall && 0 < t.t0) ||
      (if durchrechnungUeberDreiMonate then 36 ≤ t.t0 + t.t1 + t.t2 + t.t3 + t.t4 + t.t5
       else 12 ≤ t.t0 + t.t1 || 18 ≤ t.t0 + t.t1 + t.t2))

/-- Ein Kalendermonat hat höchstens 31 Arbeitstage. -/
def Tage.moeglich (t : Tage) : Bool :=
  t.t0 ≤ 31 && t.t1 ≤ 31 && t.t2 ≤ 31 && t.t3 ≤ 31 && t.t4 ≤ 31 && t.t5 ≤ 31

/-- Art. XI Abs. 6 über beide Lesarten von „bzw.“: `ja`, wenn beide es sagen, `nein`, wenn keine es sagt, sonst `offen`.
    `arbeitsunterbrechung`: In den gezählten Monaten gab es eine Arbeitsunterbrechung bei fortbestehender
    Pflichtversicherung. Satz 2 lässt sie „außer Betracht“; welche Monate dann zählen, modelliert das Modell nicht, deshalb
    wird aus einem `nein` ein `offen`. Mehr als 31 Tage in einem Monat beantwortet das Modell nicht. -/
def nachtschwerarbeitsmonatW (pflichtversichert durchrechnungUeberDreiMonate randausfall arbeitsunterbrechung : Bool)
    (t : Tage) : Wertung :=
  if !t.moeglich then .offen
  else if nachtschwerarbeitsmonat pflichtversichert durchrechnungUeberDreiMonate randausfall t =
      nachtschwerarbeitsmonatJeModell pflichtversichert durchrechnungUeberDreiMonate randausfall t then
    if nachtschwerarbeitsmonat pflichtversichert durchrechnungUeberDreiMonate randausfall t then .ja
    else if pflichtversichert && arbeitsunterbrechung then .offen else .nein
  else .offen

/-- Art. XI Abs. 6 für einen Kalendermonat des Jahres `jahr`: wie `nachtschwerarbeitsmonatW`, vor 2013 keine Antwort (`regime`). -/
def nachtschwerarbeitsmonatIm (jahr : Nat) (pflichtversichert durchrechnungUeberDreiMonate randausfall arbeitsunterbrechung : Bool)
    (t : Tage) : Option Wertung :=
  (regime jahr).bind fun r =>
    if r.monatsregel then some (nachtschwerarbeitsmonatW pflichtversichert durchrechnungUeberDreiMonate randausfall arbeitsunterbrechung t)
    else none

/-- Beidseitig: 2013 wird gerechnet, 2012 nicht. -/
theorem nsm_im_jahr :
    nachtschwerarbeitsmonatIm 2013 true false false false ⟨6, 0, 0, 0, 0, 0⟩ = some .ja ∧
    nachtschwerarbeitsmonatIm 2012 true false false false ⟨6, 0, 0, 0, 0, 0⟩ = none := by
  decide

/-- **Satz (`nsm_lesarten_ohne_durchrechnung_gleich`):** Ohne Durchrechnung über mehr als drei Monate, ohne
    Arbeitsunterbrechung und bei möglichen Tageszahlen ist die Antwort nie offen und gleich der ersten Lesart. -/
theorem nsm_lesarten_ohne_durchrechnung_gleich (p r : Bool) (t : Tage) (ht : t.moeglich = true) :
    nachtschwerarbeitsmonatW p false r false t = Wertung.ofBool (nachtschwerarbeitsmonat p false r t) := by
  have h : nachtschwerarbeitsmonatJeModell p false r t = nachtschwerarbeitsmonat p false r t := by
    simp [nachtschwerarbeitsmonatJeModell, nachtschwerarbeitsmonat, Bool.or_assoc]
  cases hb : nachtschwerarbeitsmonat p false r t <;> simp [nachtschwerarbeitsmonatW, ht, h, hb, Wertung.ofBool]

/-- **Beispiele (`nsm_lesarten_abweichung`):** Mit 5 Tagen im Monat und 7 im Vormonat ist bei Durchrechnung die Antwort offen;
    mit 6 Tagen im Monat `ja`, mit 5 und 6 `nein`. -/
theorem nsm_lesarten_abweichung :
    nachtschwerarbeitsmonatW true true false false ⟨5, 7, 0, 0, 0, 0⟩ = .offen ∧
    nachtschwerarbeitsmonatW true true false false ⟨6, 0, 0, 0, 0, 0⟩ = .ja ∧
    nachtschwerarbeitsmonatW true true false false ⟨5, 6, 0, 0, 0, 0⟩ = .nein := by decide

/-- **Beispiele (Unterbrechung und unmögliche Eingabe, `nsm_unterbrechung_offen`):** 5 Tage, ein unterbrochener Vormonat und 7
    Tage davor: ohne den Vermerk `nein`, mit Arbeitsunterbrechung `offen`; 40 Tage in einem Monat sind nicht beantwortet. -/
theorem nsm_unterbrechung_offen :
    nachtschwerarbeitsmonatW true false false false ⟨5, 0, 7, 0, 0, 0⟩ = .nein ∧
    nachtschwerarbeitsmonatW true false false true ⟨5, 0, 7, 0, 0, 0⟩ = .offen ∧
    nachtschwerarbeitsmonatW true false false false ⟨40, 0, 0, 0, 0, 0⟩ = .offen := by decide

/-- **Satz (`nsm_jeModell_monoton`):** Auch nach der zweiten Lesart bleibt ein Nachtschwerarbeitsmonat einer, wenn in keinem der
    sechs Monate weniger geleistet wird. Mit `nsm_monoton` gilt das für ein `ja` beider Lesarten. -/
theorem nsm_jeModell_monoton (p d r : Bool) {t t' : Tage} (h0 : t.t0 ≤ t'.t0) (h1 : t.t1 ≤ t'.t1) (h2 : t.t2 ≤ t'.t2)
    (h3 : t.t3 ≤ t'.t3) (h4 : t.t4 ≤ t'.t4) (h5 : t.t5 ≤ t'.t5) :
    nachtschwerarbeitsmonatJeModell p d r t = true → nachtschwerarbeitsmonatJeModell p d r t' = true := by
  unfold nachtschwerarbeitsmonatJeModell
  cases p <;> cases d <;> cases r <;> simp <;> omega

/-- **Beispiel:** Ein Tag mehr im Vormonat. -/
example : nachtschwerarbeitsmonatJeModell true false false ⟨5, 8, 0, 0, 0, 0⟩ = true :=
  nsm_jeModell_monoton true false false (t := ⟨5, 7, 0, 0, 0, 0⟩) (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide)

/-! ## Art. XI Abs. 3: Nachtschwerarbeits-Beitrag -/

/-- Art. XI Abs. 3: Der Beitragssatz im Wortlaut des Gesetzes, 2 vH, hier in Zehntel vH (20). Er ist nicht der geltende Satz
    (`satzVerordnung2020`). -/
def satzGesetz : Nat := 20

/-- Verordnung BGBl. II Nr. 373/2019 (`NOR40219506`): 3,8 vH ab dem Beitragszeitraum Jänner 2020, in Zehntel vH (38). Für
    frühere Beitragszeiträume sagt das Modell nichts. -/
def satzVerordnung2020 : Nat := 38

/-- **Art. XI Abs. 3 (exakt, in Tausendstelcent):** Der Nachtschwerarbeits-Beitrag beträgt `satz` Zehntel vH der allgemeinen
    Beitragsgrundlage in der Pensionsversicherung (`grundlageCent`, in Cent) und ist „auch von den Sonderzahlungen“ zu
    entrichten (`sonderzahlungCent`). Das Ergebnis ist in Tausendstel eines Cent angegeben (Beitrag in Cent mal 1000), damit
    keine Rundung nötig ist, die das Gesetz nicht vorgibt. -/
def beitragTausendstelCent (satz grundlageCent sonderzahlungCent : Nat) : Nat := satz * (grundlageCent + sonderzahlungCent)

/-- **Art. XI Abs. 3:** Der Beitrag fällt „für jeden Nachtschwerarbeitsmonat“ an. Zu anderen Monaten sagt Abs 3 nichts
    (`none`, nicht null). -/
def beitragMonat (nsm : Bool) (satz grundlageCent sonderzahlungCent : Nat) : Option Nat :=
  if nsm then some (beitragTausendstelCent satz grundlageCent sonderzahlungCent) else none

/-- **Satz (Linearität, `beitrag_linear`):** Der Beitrag von der Summe aus Grundlage und Sonderzahlung ist die Summe der
    Beiträge von beiden (ausgewiesen: folgt aus der Definition und zeigt, dass die Sonderzahlungen den gleichen Satz
    tragen). -/
theorem beitrag_linear (satz g s : Nat) :
    beitragTausendstelCent satz g s = beitragTausendstelCent satz g 0 + beitragTausendstelCent satz 0 s := by
  unfold beitragTausendstelCent
  rw [Nat.add_zero, Nat.zero_add, Nat.mul_add]

/-- **Satz (monoton in der Grundlage, `beitrag_monoton_nschg`):** Eine höhere Beitragsgrundlage ergibt nie einen niedrigeren
    Beitrag (ausgewiesen). -/
theorem beitrag_monoton_nschg (satz : Nat) {g g' s s' : Nat} (hg : g ≤ g') (hs : s ≤ s') :
    beitragTausendstelCent satz g s ≤ beitragTausendstelCent satz g' s' := by
  unfold beitragTausendstelCent
  exact Nat.mul_le_mul_left _ (Nat.add_le_add hg hs)

/-- **Art. XI Abs. 3 mit den Verordnungen:** Beitrag (Tausendstelcent) eines Beitragszeitraumes im Jahr `jahr` mit dem Satz, der dann gilt; `none` für einen
    Monat, der kein Nachtschwerarbeitsmonat ist (Abs 3 sagt nichts), und vor 2013 (`regime`). -/
def beitragImZeitraum (jahr : Nat) (nsm : Bool) (grundlageCent sonderzahlungCent : Nat) : Option Nat :=
  (regime jahr).bind fun r => r.satz.bind fun satz => beitragMonat nsm satz grundlageCent sonderzahlungCent

/-- Die Sätze der Jahre an derselben Grundlage: 2012 nichts, 2015 3,7 vH, 2016 3,4 vH, 2020 3,8 vH. -/
theorem beitrag_je_jahr :
    beitragImZeitraum 2012 true 300000 100000 = none ∧ beitragImZeitraum 2015 true 300000 100000 = some 14800000 ∧
    beitragImZeitraum 2016 true 300000 100000 = some 13600000 ∧ beitragImZeitraum 2020 true 300000 100000 = some 15200000 ∧
    beitragImZeitraum 2026 false 300000 100000 = none := by decide

/-- **Beispiel (3,8 vH von 3.000 Euro und 1.000 Euro Sonderzahlung, `beitrag_geltend_beispiel`):** Grundlage 300.000 Cent,
    Sonderzahlung 100.000 Cent: 15.200.000 Tausendstelcent, das sind 15.200 Cent oder 152 Euro (nach den 2 vH des Wortlauts wären
    es 80 Euro); für einen anderen Monat sagt Abs 3 nichts. -/
theorem beitrag_geltend_beispiel :
    beitragMonat true satzVerordnung2020 300000 100000 = some 15200000 ∧
    beitragTausendstelCent satzVerordnung2020 300000 100000 / 1000 = 15200 ∧
    beitragTausendstelCent satzGesetz 300000 100000 / 1000 = 8000 ∧
    beitragMonat false satzVerordnung2020 300000 100000 = none := by decide

/-! ## Art. XI Abs. 5 und Art. XIII Abs. 12: Anpassung des Satzes -/

/-- **Art. XIII Abs. 12:** „Art. XI Abs. 5 ist in den Kalenderjahren 1997 bis 2011 und in den Kalenderjahren 2017 sowie 2020 bis
    2025 nicht anzuwenden.“ Ist `jahr` ein solches Kalenderjahr? Gelesen als das Jahr, in dem die Verordnung erlassen wird (Lesart; die Verordnungen
    von 2012, 2015 und 2019 passen dazu). `false` sagt nur, dass Abs 12 das Jahr nicht nennt. Die Funktion wird von keiner Beitragsrechnung gelesen. -/
def abs5Gesperrt (jahr : Nat) : Bool :=
  (1997 ≤ jahr && jahr ≤ 2011) || jahr == 2017 || (2020 ≤ jahr && jahr ≤ 2025)

/-- **Beispiele (Grenzen der Sperrjahre, `abs5_gesperrt_jahre`):** 1997, 2011, 2017, 2020 und 2025 sind genannt, 1996, 2012,
    2016, 2018, 2019 und 2026 nicht. -/
theorem abs5_gesperrt_jahre :
    abs5Gesperrt 1996 = false ∧ abs5Gesperrt 1997 = true ∧ abs5Gesperrt 2011 = true ∧ abs5Gesperrt 2012 = false ∧
    abs5Gesperrt 2016 = false ∧ abs5Gesperrt 2017 = true ∧ abs5Gesperrt 2018 = false ∧ abs5Gesperrt 2019 = false ∧
    abs5Gesperrt 2020 = true ∧ abs5Gesperrt 2025 = true ∧ abs5Gesperrt 2026 = false := by decide

/-- Die Verordnungen ergingen in Jahren, die Abs 12 nicht nennt; 2020, das Jahr, für das die dritte gilt, ist genannt (deshalb die Lesart „Jahr der Erlassung“). -/
theorem verordnungen_in_offenen_jahren :
    abs5Gesperrt 2012 = false ∧ abs5Gesperrt 2015 = false ∧ abs5Gesperrt 2019 = false ∧ abs5Gesperrt 2020 = true := by decide

/-- **Art. XI Abs. 5 Satz 2:** „Änderungen dieses Hundertsatzes um weniger als fünf Prozentpunkte bleiben hiebei außer
    Betracht.“ Ob der Schritt von `alt` auf `neu` (beide in Zehntel Prozentpunkten) nach dem Wortlaut beachtet würde (Lesart: Unterschied in
    beiden Richtungen; die Verordnungen der Praxis halten diese Schwelle nicht, siehe `## Spannungen`). -/
def aenderungBeachtlich (alt neu : Nat) : Bool := 50 ≤ (if alt ≤ neu then neu - alt else alt - neu)

/-- **Beispiele (Grenze fünf Prozentpunkte, `aenderung_grenzen_nschg`):** Von 2 vH auf 7 vH wird beachtet, auf 6,9 vH nicht; von 8 auf 3
    wird beachtet, auf 3,1 nicht. -/
theorem aenderung_grenzen_nschg :
    aenderungBeachtlich 20 70 = true ∧ aenderungBeachtlich 20 69 = false ∧
    aenderungBeachtlich 80 30 = true ∧ aenderungBeachtlich 80 31 = false := by decide

/-- **Die Spannung:** Keiner der Schritte der Verordnungen erreicht fünf Prozentpunkte. -/
theorem verordnungen_unter_fuenf_punkten :
    aenderungBeachtlich satzGesetz 37 = false ∧ aenderungBeachtlich 37 34 = false ∧ aenderungBeachtlich 34 satzVerordnung2020 = false := by decide

/-! ## Art. XI Abs. 2: Ersatz des Bundes -/

/-- **Art. XI Abs. 2 Satz 2:** Der Bund ersetzt den Pensionsversicherungsträgern die Aufwendungen (`gesamtCent`: Sonderruhegeld,
    Krankenversicherungsbeitrag der Empfänger und Gesundheitsvorsorge), „höchstens jedoch 110 vH des Aufwandes für
    Sonderruhegeld“ (`sonderruhegeldCent`). Ergebnis in Hundertstelcent (Cent mal 100), die Obergrenze ohne Rundung. -/
def ersatzHundertstelCent (gesamtCent sonderruhegeldCent : Nat) : Nat := min (100 * gesamtCent) (110 * sonderruhegeldCent)

/-- **Satz (voller Ersatz, `ersatz_voll_gdw`):** Die Aufwendungen werden genau dann ganz ersetzt, wenn sie 110 vH des Aufwands
    für Sonderruhegeld nicht übersteigen. -/
theorem ersatz_voll_gdw (g s : Nat) : ersatzHundertstelCent g s = 100 * g ↔ 100 * g ≤ 110 * s := by
  unfold ersatzHundertstelCent
  omega

/-- **Beispiel:** Genau 110 vH werden noch ganz ersetzt. -/
example : ersatzHundertstelCent 1100000 1000000 = 100 * 1100000 :=
  (ersatz_voll_gdw 1100000 1000000).2 (by decide)

/-- **Satz (`ersatz_mindestens_sonderruhegeld`):** Enthalten die Aufwendungen den Aufwand für Sonderruhegeld (Abs 2 Satz 1,
    `s ≤ g`), wird dieser immer ganz ersetzt. -/
theorem ersatz_mindestens_sonderruhegeld (g s : Nat) (h : s ≤ g) : 100 * s ≤ ersatzHundertstelCent g s := by
  unfold ersatzHundertstelCent
  omega

/-- **Beispiel:** 1.000.000 Cent Sonderruhegeld in 1.500.000 Cent Aufwendungen. -/
example : 100 * 1000000 ≤ ersatzHundertstelCent 1500000 1000000 :=
  ersatz_mindestens_sonderruhegeld 1500000 1000000 (by decide)

/-- **Beispiele (Deckel wirkt und wirkt nicht, `ersatz_beispiele_nschg`):** Sonderruhegeld 1.000.000 Cent, Gesamtaufwand 1.150.000 Cent:
    Ersatz höchstens 1.100.000 Cent (110.000.000 Hundertstelcent); bei Gesamtaufwand 1.050.000 Cent werden alle ersetzt. -/
theorem ersatz_beispiele_nschg :
    ersatzHundertstelCent 1150000 1000000 = 110000000 ∧ ersatzHundertstelCent 1050000 1000000 = 105000000 := by decide

/-! ## Grenzfälle -/

/-- Die vier Angaben werden unverändert weitergegeben: Durchrechnung, Randausfall und Arbeitsunterbrechung wirken je für sich. -/
example : nachtschwerarbeitsmonatIm 2020 true true false false ⟨5, 7, 0, 0, 0, 0⟩ = some .offen := by decide
example : nachtschwerarbeitsmonatIm 2020 true false false true ⟨5, 0, 7, 0, 0, 0⟩ = some .offen := by decide

end AustrianLawLean.NSchG.Monat
