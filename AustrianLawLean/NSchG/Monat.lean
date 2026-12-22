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
  Nr. 373/2019 setzt ihn ab dem Beitragszeitraum Jänner 2020 fest (`satzVerordnung2020`). Das Modell gibt den Beitrag in
  Tausendstelcent an (`beitragTausendstelCent`), um keine Rundung zu erfinden; die Rundung eines Beitrags auf Cent steht im Gesetz nicht. Art. XI
  Abs. 3 begründet ihn „für jeden Nachtschwerarbeitsmonat“; zu anderen Monaten sagt Abs 3 nichts (`beitragMonat` liefert dort
  `none`, ausgewiesen).
* **Jahre ohne Anpassung durch Verordnung (ausgewiesen, `abs5_gesperrt_jahre`):** Art. XIII Abs. 12 schließt Art. XI Abs. 5 in den Jahren 1997
  bis 2011, 2017 und 2020 bis 2025 aus (Beispiele an den Grenzen). Die Abfrage nach dem Titel der Verordnung am 22. 12. 2026 ergab
  nur die Verordnung BGBl. II Nr. 373/2019; das Modell nimmt ihren Satz als geltend an (Lesart: keine spätere Verordnung gefunden).
  Wie die Änderung von 2 vH auf 3,8 vH zu Abs. 5 Satz 2 (weniger als fünf Prozentpunkte bleiben außer Betracht) passt, ist nicht
  geprüft; `aenderungBeachtlich` rechnet nur den Wortlaut dieses Satzes und entscheidet nichts über die Gültigkeit der Verordnung.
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
* **Zeitliche Geltung:** Art. XI Abs. 6 in dieser Fassung gilt nach Art. XIV Abs. 7 (RIS, Fassung vom 13. Dezember 2026) seit 1. Jänner 2013; frühere
  Monate sind nicht modelliert. Die freiwillige Beitragsleistung nach Art. XIII Abs. 11 und die Gleichstellung früherer
  Beitragsmonate (Art. XIII Abs. 6, 8, 13) sind nicht modelliert.
* **Meldungen:** Die Frist der laufenden Meldung (Art. VIII Abs. 2 lit. b, siehe Befunde) und die Erstmeldungen nach Art. XIII
  Abs. 5 und 9 (bis 31. Oktober 1981 bzw. 30. April 1993, erledigt).
* **Frühere Beitragssätze:** Sätze für Beitragszeiträume vor Jänner 2020 (frühere Verordnungen nach Art. XI Abs. 5) sind nicht
  gelesen und nicht modelliert.
* **Allgemeine Beitragsgrundlage und Höchstbeitragsgrundlage:** Der Beitrag wird von der Grundlage gerechnet, die der Aufrufer
  angibt; ob und wie das Gesetz die Grundlage nach oben begrenzt (ASVG), ist nicht gelesen. Die Verordnung nach Art. XI Abs. 5
  und deren Wirkung (Beginn mit dem ersten Beitragszeitraum des folgenden Geschäftsjahres) sind nicht modelliert.
* **Abs 1, 4:** Erfolgsrechnung, Abfuhr der Beiträge an den Bund und Vergütung der Krankenversicherungsträger.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. XI, XIII Abs 12 NSchG, OGH RS0153231 | `nsm_monoton`, `nsm_grenzen`, `nsm_lesarten_abweichung`, `ersatz_voll_gdw`

namespace AustrianLawLean.NSchG.Monat

open AustrianLawLean.Grundlagen.Wertung (Wertung)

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

/-- **Satz (monoton in der Grundlage, `beitrag_monoton`):** Eine höhere Beitragsgrundlage ergibt nie einen niedrigeren
    Beitrag (ausgewiesen). -/
theorem beitrag_monoton (satz : Nat) {g g' s s' : Nat} (hg : g ≤ g') (hs : s ≤ s') :
    beitragTausendstelCent satz g s ≤ beitragTausendstelCent satz g' s' := by
  unfold beitragTausendstelCent
  exact Nat.mul_le_mul_left _ (Nat.add_le_add hg hs)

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
    2025 nicht anzuwenden.“ Ist `jahr` ein solches Kalenderjahr? Das Modell liest es als das Jahr, für das der Satz geändert
    würde (Lesart; Abs 5 knüpft die Wirkung an das folgende Geschäftsjahr). `false` sagt nur, dass Abs 12 das Jahr nicht nennt.
    Die Funktion wird von keiner Beitragsrechnung gelesen. -/
def abs5Gesperrt (jahr : Nat) : Bool :=
  (1997 ≤ jahr && jahr ≤ 2011) || jahr == 2017 || (2020 ≤ jahr && jahr ≤ 2025)

/-- **Beispiele (Grenzen der Sperrjahre, `abs5_gesperrt_jahre`):** 1997, 2011, 2017, 2020 und 2025 sind genannt, 1996, 2012,
    2016, 2018, 2019 und 2026 nicht. -/
theorem abs5_gesperrt_jahre :
    abs5Gesperrt 1996 = false ∧ abs5Gesperrt 1997 = true ∧ abs5Gesperrt 2011 = true ∧ abs5Gesperrt 2012 = false ∧
    abs5Gesperrt 2016 = false ∧ abs5Gesperrt 2017 = true ∧ abs5Gesperrt 2018 = false ∧ abs5Gesperrt 2019 = false ∧
    abs5Gesperrt 2020 = true ∧ abs5Gesperrt 2025 = true ∧ abs5Gesperrt 2026 = false := by decide

/-- **Art. XI Abs. 5 Satz 2:** „Änderungen dieses Hundertsatzes um weniger als fünf Prozentpunkte bleiben hiebei außer
    Betracht.“ Ob ein errechneter neuer Satz `neu` gegenüber dem geltenden `alt` beachtet wird (Lesart: Unterschied in
    beiden Richtungen, `alt` und `neu` in Prozentpunkten). -/
def aenderungBeachtlich (alt neu : Nat) : Bool := 5 ≤ (if alt ≤ neu then neu - alt else alt - neu)

/-- **Beispiele (Grenze fünf Prozentpunkte, `aenderung_grenzen`):** Von 2 vH auf 7 vH wird beachtet, auf 6 vH nicht; von 8 auf 3
    wird beachtet, auf 4 nicht. -/
theorem aenderung_grenzen :
    aenderungBeachtlich 2 7 = true ∧ aenderungBeachtlich 2 6 = false ∧
    aenderungBeachtlich 8 3 = true ∧ aenderungBeachtlich 8 4 = false := by decide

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

/-- **Beispiele (Deckel wirkt und wirkt nicht, `ersatz_beispiele`):** Sonderruhegeld 1.000.000 Cent, Gesamtaufwand 1.150.000 Cent:
    Ersatz höchstens 1.100.000 Cent (110.000.000 Hundertstelcent); bei Gesamtaufwand 1.050.000 Cent werden alle ersetzt. -/
theorem ersatz_beispiele :
    ersatzHundertstelCent 1150000 1000000 = 110000000 ∧ ersatzHundertstelCent 1050000 1000000 = 105000000 := by decide

end AustrianLawLean.NSchG.Monat
