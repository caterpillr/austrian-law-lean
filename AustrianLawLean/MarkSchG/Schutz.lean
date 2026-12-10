import AustrianLawLean.Grundlagen.Wertung

/-!
# Marke: Eintragung, Schutzdauer, Löschung, Verwirkung (§§ 1, 2, 4, 19, 33a, 34, 58 MSchG 1970)

Das Markenschutzgesetz 1970 (Gesetzesnummer 10002180) heißt im RIS und in der Rechtsprechung „MSchG“.
Das Verzeichnis `MSchG/` gehört schon dem Mutterschutzgesetz, deshalb liegt dieses Modul unter
`MarkSchG/`.

Fassung: RIS, geltende Fassung am 4. Dezember 2026. § 1 (`NOR40209561`), § 2 (`NOR40209562`), § 4
(`NOR40209563`), § 19 (`NOR40194825`), § 33a (`NOR40209579`), § 34 (`NOR40209582`), § 58
(`NOR40209586`).

Zitate:
* **§ 1 MSchG:** „Marken können Zeichen aller Art sein, insbesondere Wörter, einschließlich
  Personennamen, oder Abbildungen, Buchstaben, Zahlen, Farben, die Form oder Verpackung der Ware oder
  Klänge, soweit solche Zeichen geeignet sind, 1) Waren oder Dienstleistungen eines Unternehmens von
  denjenigen anderer Unternehmen zu unterscheiden und 2) im Markenregister in einer Weise dargestellt
  zu werden, dass die zuständigen Behörden und das Publikum den Gegenstand des ihrem Inhaber gewährten
  Schutzes klar und eindeutig bestimmen können.“
* **§ 2 Abs 1 MSchG:** „Der Erwerb des Markenrechtes erfordert die Eintragung der Marke in das
  Markenregister.“
* **§ 4 Abs 1 MSchG (Auszug):** „Von der Registrierung ausgeschlossen sind Zeichen, die […] 2. nicht als
  Marke gemäß § 1 eintragungsfähig sind; 3. keine Unterscheidungskraft haben; 4. ausschließlich aus
  Zeichen oder Angaben bestehen, welche im Verkehr zur Bezeichnung der Art, der Beschaffenheit, der
  Menge, der Bestimmung, des Wertes, der geographischen Herkunft oder der Zeit der Herstellung der Ware
  oder der Erbringung der Dienstleistung oder zur Bezeichnung sonstiger Merkmale der Ware oder
  Dienstleistung dienen können; 5. ausschließlich aus Zeichen oder Angaben bestehen, die im allgemeinen
  Sprachgebrauch oder in den redlichen und ständigen Verkehrsgepflogenheiten zur Bezeichnung der Ware
  oder Dienstleistung üblich sind; […] 7. gegen die öffentliche Ordnung oder gegen die guten Sitten
  verstoßen; 8. geeignet sind, das Publikum zum Beispiel über die Art, die Beschaffenheit oder die
  geographische Herkunft der Ware oder Dienstleistung zu täuschen; […]“
* **§ 4 Abs 2 MSchG:** „Die Registrierung wird jedoch in den Fällen des Abs. 1 Z 3, 4 und 5 zugelassen,
  wenn das Zeichen innerhalb der beteiligten Verkehrskreise vor der Anmeldung infolge seiner Benutzung
  Unterscheidungskraft im Inland erworben hat.“
* **§ 19 Abs 1 MSchG:** „Das Markenrecht entsteht mit dem Tag der Eintragung in das Markenregister
  (Registrierung). Die Schutzdauer beträgt zehn Jahre ab dem Tag der Anmeldung. Sie kann durch
  rechtzeitige Zahlung einer Erneuerungsgebühr immer wieder um zehn Jahre verlängert werden. Die neue
  Schutzdauer ist ohne Rücksicht auf den Tag der Erneuerung vom Ende der unmittelbar vorangegangenen
  Schutzdauer an zu berechnen.“
* **§ 33a Abs 1 MSchG:** „Jedermann kann die Löschung einer im Inland registrierten oder gemäß § 2 Abs. 2
  in Österreich Schutz genießenden Marke beantragen, soweit diese für die Waren oder Dienstleistungen,
  für die sie eingetragen ist, innerhalb der letzten fünf Jahre vor dem Tag der Antragstellung im Inland
  weder vom Markeninhaber noch mit dessen Zustimmung von einem Dritten ernsthaft kennzeichenmäßig im
  Sinne des § 10a benutzt wurde, es sei denn, dass der Markeninhaber die Nichtbenutzung rechtfertigen
  kann.“
* **§ 33a Abs 3 und 5 MSchG:** „Eine erstmalige oder wiederaufgenommene Benutzung nach einem
  ununterbrochenen Zeitraum der Nichtbenutzung von fünf Jahren, die innerhalb von drei Monaten vor
  einem Löschungsantrag gemäß Abs. 1 erfolgt ist, bleibt unberücksichtigt, wenn die Vorbereitungen für
  diese Benutzung erst stattgefunden haben, nachdem der Markeninhaber Kenntnis davon erlangt hat, dass
  der Löschungsantrag gestellt werden könnte.“ „Die Benutzung ist vom Markeninhaber nachzuweisen.“
* **§ 34 MSchG:** „Jedermann kann die Löschung einer Marke begehren, wenn der Anmelder bei der Anmeldung
  bösgläubig war.“
* **§ 58 Abs 1 Satz 1 MSchG:** „Hat der Inhaber einer älteren Marke die Benutzung eine jüngeren
  registrierten Marke im Inland während eines Zeitraumes von fünf aufeinanderfolgenden Jahren in
  Kenntnis dieser Benutzung geduldet, so kann er sich hinsichtlich der Waren oder Dienstleistungen, für
  die diese jüngere Marke benutzt worden ist, nicht aufgrund seines älteren Rechts der Benutzung
  widersetzen, es sei denn, die Anmeldung der jüngeren Marke wurde bösgläubig vorgenommen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "MSchG §33a" --gericht Justiz` (27 Treffer, 10 gezeigt). Nur was im Wortlaut
steht:
* **RS0123518 (OGH):** „Der Beklagte muss im Verletzungsprozess nach Ablauf der Benutzungsschonfrist das
  Erlöschen der Marke wegen nicht ernsthafter Benutzung nur behaupten; dem Kläger (Markeninhaber)
  obliegt dann die Behauptung und der Beweis, dass er oder mit seiner Zustimmung ein Dritter die Marke
  ernsthaft benutzt habe. Bei Fehlen entsprechender Behauptungen oder einem non liquet auf der
  Sachverhaltsebene ist vom Vorliegen des Löschungstatbestands und damit auch vom Erlöschen des
  Unterlassungsanspruchs auszugehen.“ Im Modell: Beweislast des Markeninhabers, `benutzung_unbewiesen`.

## Befunde

* **Verkehrsdurchsetzung heilt nur drei Gründe (`verkehrsgeltung_heilt_nur_z3_z4_z5`):** Ein Zeichen, das
  gegen die guten Sitten verstößt oder täuscht (§ 4 Abs 1 Z 7, 8), wird auch durch noch so große
  Verkehrsgeltung nicht eintragbar; fehlende Unterscheidungskraft, beschreibende und übliche Zeichen
  (Z 3, 4, 5) schon (§ 4 Abs 2).
* **Spät eingetragen heißt kürzer geschützt (`spaetere_eintragung_kuerzerer_schutz`):** Die Schutzdauer
  läuft ab der Anmeldung, das Markenrecht entsteht aber erst mit der Eintragung (§ 19 Abs 1): Jeder
  Monat Verzögerung bei der Eintragung kürzt die verbleibende Schutzdauer der ersten Schutzdauer um
  einen Monat, solange noch Schutz übrig ist (`spaetere_eintragung_ein_monat_weniger`); nach Ablauf der
  ersten Schutzdauer ist der Rest null (`spaetere_eintragung_kuerzerer_schutz` sagt nur, dass er nie
  länger wird).
* **Verlängerung ohne Lücke (`erneuerung_schliesst_an`):** Die neue Schutzdauer schließt an das Ende der
  vorangegangenen an, egal wann die Erneuerungsgebühr gezahlt wird; die Endzeitpunkte hängen nur an der
  Zahl der Verlängerungen.
* **Mehr Benutzung, nie leichter löschbar (`zusaetzliche_benutzung_nie_schlechter`):** Eine zusätzliche
  Benutzung macht die Löschung wegen Nichtbenutzung nie wahrscheinlicher; Beispiele für beide Ausgänge
  in `benutzung_verhindert_loeschung` (ohne Benutzung löschbar, mit Benutzung im letzten Jahr nicht).
* **Fünf Jahre Duldung (`verwirkung_fuenf_jahre`):** Wer die Benutzung einer jüngeren Marke fünf Jahre in
  Kenntnis duldet, kann sich ihr nicht mehr widersetzen, außer die Anmeldung war bösgläubig.

**Annahmen:** (1) Zeiten sind ganze Monate seit einem Bezugspunkt, „fünf Jahre“ heißt 60 Monate und
„innerhalb der letzten fünf Jahre vor dem Tag der Antragstellung“ heißt: Benutzung im Monat `m`, wenn
`antrag ≤ m + 60` und `m ≤ antrag`; der Tag der Antragstellung selbst und die tagesgenaue Frist sind nicht
modelliert. (2) Ob ein Zeichen unterscheidungskräftig, beschreibend, üblich oder täuschend ist, geben
Parameter vor.

## Wertung Unterscheidungseignung (AP 177)

Ob das Zeichen geeignet ist, Waren oder Dienstleistungen eines Unternehmens von denen anderer zu unterscheiden (§ 1 Z 1), ist seit
AP 177 eine `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`), früher `Bool := true`; die Voreinstellung ist `offen`. Bei `offen`
liefert `registrierung` den Ausgang `unterscheidungseignungOffen`, wenn es auf diese Wertung ankommt; schließt schon ein anderer
Grund das Zeichen aus (nicht heilbarer Grund, oder heilbarer Grund ohne Verkehrsdurchsetzung), steht `ausgeschlossen` bei jeder
Entscheidung fest (`registrierung_offen_ausgeschlossen_bleibt`). Die übrigen Felder (`darstellbar` mit Voreinstellung `true`) bleiben
`Bool`.

## Nicht modelliert

* Die weiteren Ausschlussgründe des § 4 Abs 1 (Z 1 Hoheitszeichen, Z 6 Formmarken, Z 9 bis 12
  Ursprungsbezeichnungen, Weine, Spezialitäten, Sortenbezeichnungen) außer als Sammelparameter, § 4
  Abs 3, § 5, § 6.
* Das Registrierungsverfahren (§§ 16 ff, Widerspruch §§ 29a bis 29c), die Benutzungsschonfrist nach § 33a
  Abs 1a und 1b, Abs 2 (gesetzliche Beschränkungen des Verkehrs), Abs 4 (abweichende Benutzungsformen,
  Export), § 58 Abs 2 und 3, die Unionsmarke und internationale Registrierungen (§ 2 Abs 2 und 3).
* Die Löschung wegen Verfalls aus anderen Gründen, Nichtigkeit, Umschreibung (§ 11), Lizenzen (§ 14).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.MarkSchG.Schutz

/-- Ergebnis der Prüfung, ob ein Zeichen eingetragen werden kann (§ 1, § 4). „Nicht eintragbar“ ist ein
    eigenes Ergebnis, kein „erlaubt“. -/
inductive Registrierung where
  /-- Kein Ausschlussgrund nach § 4 Abs 1 und eintragungsfähig nach § 1. -/
  | eintragbar
  /-- Nur wegen Verkehrsdurchsetzung (§ 4 Abs 2) eintragbar: Z 3, 4 oder 5 liegen vor, aber das Zeichen
      hat im Inland Unterscheidungskraft erworben. -/
  | eintragbarWegenVerkehrsdurchsetzung
  /-- Ausgeschlossen. -/
  | ausgeschlossen
  /-- Ob das Zeichen eintragbar ist, hängt an der nicht entschiedenen Wertung `unterscheidungsgeeignet` (AP 177): kein anderer Grund
      schließt es schon aus. -/
  | unterscheidungseignungOffen
  deriving DecidableEq, Repr

/-- Die Parameter eines Zeichens. -/
structure Zeichen where
  /-- § 1 Z 1: geeignet, Waren oder Dienstleistungen eines Unternehmens von denen anderer zu
      unterscheiden (Wertung als Parameter; seit AP 177 `Wertung`, Voreinstellung `offen`, früher `Bool := true`). -/
  unterscheidungsgeeignet : Grundlagen.Wertung.Wertung := .offen
  /-- § 1 Z 2: im Markenregister klar und eindeutig darstellbar (Parameter). -/
  darstellbar : Bool := true
  /-- § 4 Abs 1 Z 3: keine Unterscheidungskraft (Parameter). -/
  ohneUnterscheidungskraft : Bool := false
  /-- § 4 Abs 1 Z 4: besteht ausschließlich aus beschreibenden Angaben (Parameter). -/
  beschreibend : Bool := false
  /-- § 4 Abs 1 Z 5: besteht ausschließlich aus üblichen Angaben (Parameter). -/
  ueblich : Bool := false
  /-- § 4 Abs 1 Z 7: verstößt gegen die öffentliche Ordnung oder die guten Sitten (Parameter). -/
  sittenwidrig : Bool := false
  /-- § 4 Abs 1 Z 8: geeignet, das Publikum zu täuschen (Parameter). -/
  taeuschend : Bool := false
  /-- Sonstige Ausschlussgründe des § 4 Abs 1 (Z 1, 6, 9 bis 12; Sammelparameter). -/
  sonstigerAusschluss : Bool := false
  /-- § 4 Abs 2: im Inland durch Benutzung Unterscheidungskraft erworben (Parameter). -/
  verkehrsdurchgesetzt : Bool := false
  deriving DecidableEq, Repr

/-- Kern der Prüfung über drei Gruppen von Gründen: `nichtheilbar` (Gründe, die § 4 Abs 2 nicht
    heilt), `heilbar` (Z 3, 4, 5) und `verkehr` (Verkehrsdurchsetzung). -/
def registrierungAus (nichtheilbar heilbar verkehr : Bool) : Registrierung :=
  if nichtheilbar then .ausgeschlossen
  else if heilbar then (if verkehr then .eintragbarWegenVerkehrsdurchsetzung else .ausgeschlossen)
  else .eintragbar

/-- § 1 und § 4 Abs 1 und 2: Kann das Zeichen registriert werden? Z 2 des § 4 Abs 1 ist erfüllt, wenn
    § 1 nicht erfüllt ist. -/
def registrierung (z : Zeichen) : Registrierung :=
  let andere := !z.darstellbar || z.sittenwidrig || z.taeuschend || z.sonstigerAusschluss
  let heilbar := z.ohneUnterscheidungskraft || z.beschreibend || z.ueblich
  match z.unterscheidungsgeeignet with
  | .nein => .ausgeschlossen
  | .ja => registrierungAus andere heilbar z.verkehrsdurchgesetzt
  | .offen =>
    if andere || (heilbar && !z.verkehrsdurchgesetzt) then .ausgeschlossen
    else .unterscheidungseignungOffen

/-- **Satz (Entfaltung für entschiedene Wertungen, AP 177):** Ist die Unterscheidungseignung mit `ja` entschieden, rechnet
    `registrierung` wie `registrierungAus`; mit `nein` ist das Zeichen ausgeschlossen. -/
theorem registrierung_entschieden (z : Zeichen) :
    (z.unterscheidungsgeeignet = .ja →
      registrierung z = registrierungAus (!z.darstellbar || z.sittenwidrig || z.taeuschend || z.sonstigerAusschluss)
        (z.ohneUnterscheidungskraft || z.beschreibend || z.ueblich) z.verkehrsdurchgesetzt) ∧
    (z.unterscheidungsgeeignet = .nein → registrierung z = .ausgeschlossen) := by
  constructor
  · intro h; simp [registrierung, h]
  · intro h; simp [registrierung, h]

/-- **Satz (offene Wertung, AP 177):** Ist das Zeichen bei offener Unterscheidungseignung schon `ausgeschlossen`, so bleibt es bei jeder
    Entscheidung der Wertung dabei. Die Wertung muss dann nicht entschieden werden. -/
theorem registrierung_offen_ausgeschlossen_bleibt (z : Zeichen) (w : Grundlagen.Wertung.Wertung)
    (h : z.unterscheidungsgeeignet = .offen) (hb : registrierung z = .ausgeschlossen) :
    registrierung { z with unterscheidungsgeeignet := w } = .ausgeschlossen := by
  unfold registrierung at hb ⊢
  simp only [h] at hb
  cases hA : (!z.darstellbar || z.sittenwidrig || z.taeuschend || z.sonstigerAusschluss) <;>
    cases hH : (z.ohneUnterscheidungskraft || z.beschreibend || z.ueblich) <;>
    cases hV : z.verkehrsdurchgesetzt <;> cases w <;> simp_all [registrierungAus]

/-- Befund: Verkehrsdurchsetzung heilt nur die Gründe der Z 3, 4 und 5, nie die der Z 2, 7, 8 (und die
    übrigen). -/
theorem verkehrsgeltung_heilt_nur_z3_z4_z5 (h v : Bool) :
    registrierungAus true h v = .ausgeschlossen ∧
    registrierungAus false true true = .eintragbarWegenVerkehrsdurchsetzung ∧
    registrierungAus false true false = .ausgeschlossen := by
  cases h <;> cases v <;> simp [registrierungAus]

/-- Befund: Mit Verkehrsdurchsetzung ist ein Zeichen nie schlechter gestellt als ohne: Was ohne sie
    nicht ausgeschlossen ist, ist es mit ihr auch nicht. -/
theorem verkehr_nie_schlechter (n h : Bool)
    (hz : registrierungAus n h false ≠ .ausgeschlossen) :
    registrierungAus n h true ≠ .ausgeschlossen := by
  cases n <;> cases h <;> simp_all [registrierungAus]

/-- Beispiele (Nicht-Leerheit): alle drei Ausgänge bei entschiedener Unterscheidungseignung (`ja`). -/
example :
    registrierung { unterscheidungsgeeignet := .ja } = .eintragbar ∧
    registrierung { unterscheidungsgeeignet := .ja, beschreibend := true, verkehrsdurchgesetzt := true }
      = .eintragbarWegenVerkehrsdurchsetzung ∧
    registrierung { unterscheidungsgeeignet := .ja, beschreibend := true } = .ausgeschlossen ∧
    registrierung { unterscheidungsgeeignet := .ja, taeuschend := true, verkehrsdurchgesetzt := true } = .ausgeschlossen ∧
    registrierung { unterscheidungsgeeignet := .ja, darstellbar := false } = .ausgeschlossen ∧
    registrierung { unterscheidungsgeeignet := .nein } = .ausgeschlossen := by
  decide

/-- **Beispiel (offene Wertung, AP 177):** Ob ein Zeichen unterscheidungsgeeignet ist, ist nicht entschieden: Das Ergebnis ist
    `unterscheidungseignungOffen` (mit `ja` eintragbar, mit `nein` ausgeschlossen). Was bei offener Wertung feststeht: Ist das Zeichen
    täuschend (§ 4 Abs 1 Z 8) oder beschreibend ohne Verkehrsdurchsetzung, ist es schon `ausgeschlossen`, und es bleibt so bei jeder
    Entscheidung der Wertung (`registrierung_offen_ausgeschlossen_bleibt`). Beschreibend mit Verkehrsdurchsetzung hängt dagegen an der
    Wertung. -/
theorem registrierung_offen_beispiele :
    registrierung {} = .unterscheidungseignungOffen ∧
    registrierung { unterscheidungsgeeignet := .ja } = .eintragbar ∧
    registrierung { taeuschend := true } = .ausgeschlossen ∧
    registrierung { taeuschend := true, unterscheidungsgeeignet := .ja } = .ausgeschlossen ∧
    registrierung { taeuschend := true, unterscheidungsgeeignet := .nein } = .ausgeschlossen ∧
    registrierung { beschreibend := true } = .ausgeschlossen ∧
    registrierung { beschreibend := true, verkehrsdurchgesetzt := true } = .unterscheidungseignungOffen ∧
    registrierung { beschreibend := true, verkehrsdurchgesetzt := true, unterscheidungsgeeignet := .ja }
      = .eintragbarWegenVerkehrsdurchsetzung := by
  decide

/-- `registrierung_offen_ausgeschlossen_bleibt` angewendet (Nicht-Leerheit der Annahmen: Wertung offen, Ergebnis `ausgeschlossen`). -/
example : registrierung { taeuschend := true, unterscheidungsgeeignet := .ja } = .ausgeschlossen :=
  registrierung_offen_ausgeschlossen_bleibt { taeuschend := true } .ja rfl (by decide)

/-- § 2 Abs 1 und § 19 Abs 1 Satz 1: Das Markenrecht besteht erst mit der Eintragung. -/
def markenrechtBesteht (eingetragen : Bool) : Bool := eingetragen

/-- § 19 Abs 1: Ende der Schutzdauer (in Monaten) nach `n` Verlängerungen: zehn Jahre ab dem Tag der
    Anmeldung, jede Verlängerung um weitere zehn Jahre, angeschlossen an das Ende der vorangegangenen
    Schutzdauer (der Tag der Erneuerung ist ohne Einfluss). -/
def schutzende (anmeldung n : Nat) : Nat := anmeldung + 120 * (n + 1)

/-- § 19 Abs 1: Die Schutzdauer läuft ab der Anmeldung, das Markenrecht besteht aber erst ab der
    Eintragung: Die Monate des Schutzes ab der Eintragung bis zum Ende der ersten Schutzdauer. -/
def restSchutz (anmeldung eintragung : Nat) : Nat := schutzende anmeldung 0 - eintragung

/-- Befund: Jede spätere Eintragung kürzt den verbleibenden Schutz der ersten Schutzdauer. -/
theorem spaetere_eintragung_kuerzerer_schutz (a e e' : Nat) (h : e ≤ e') :
    restSchutz a e' ≤ restSchutz a e := by
  unfold restSchutz schutzende
  omega

/-- Befund: Solange noch Schutz der ersten Schutzdauer übrig ist (Eintragung vor ihrem Ende), kürzt jeder
    weitere Monat bis zur Eintragung den Rest um genau einen Monat; danach bleibt er null. -/
theorem spaetere_eintragung_ein_monat_weniger (a e : Nat) (h : e < schutzende a 0) :
    restSchutz a (e + 1) + 1 = restSchutz a e := by
  unfold restSchutz schutzende at *
  omega

/-- Beispiel: Anmeldung im Monat 0 (Schutz bis Monat 120): Eintragung im Monat 10 lässt 110 Monate,
    im Monat 11 noch 109; ab Ende der ersten Schutzdauer ist der Rest null. -/
example : restSchutz 0 10 = 110 ∧ restSchutz 0 11 = 109 ∧ restSchutz 0 130 = 0 ∧
    restSchutz 0 140 = 0 := by decide

/-- Befund: Die neue Schutzdauer schließt an das Ende der vorangegangenen an. -/
theorem erneuerung_schliesst_an (a n : Nat) : schutzende a (n + 1) = schutzende a n + 120 := by
  unfold schutzende
  omega

/-- Eine Benutzung der Marke: Monat und ob sie erst nach Kenntnis vom möglichen Löschungsantrag
    vorbereitet wurde (§ 33a Abs 3). -/
structure Benutzung where
  /-- Monat der ernsthaften kennzeichenmäßigen Benutzung im Inland. -/
  monat : Nat
  /-- Die Vorbereitungen fanden erst statt, nachdem der Markeninhaber vom möglichen Löschungsantrag
      Kenntnis hatte (§ 33a Abs 3; Parameter). -/
  nachKenntnisVorbereitet : Bool := false
  deriving DecidableEq, Repr

/-- § 33a Abs 3: Eine Benutzung bleibt unberücksichtigt, wenn sie nach fünf Jahren ununterbrochener
    Nichtbenutzung (zuvor) innerhalb von drei Monaten vor dem Antrag erfolgt und erst nach Kenntnis
    vorbereitet wurde. -/
def unberuecksichtigt (antrag : Nat) (alle : List Benutzung) (b : Benutzung) : Bool :=
  b.nachKenntnisVorbereitet && antrag ≤ b.monat + 3 &&
    !(alle.any fun c => c.monat < b.monat && b.monat ≤ c.monat + 60)

/-- § 33a Abs 1 (mit Abs 3): Die Benutzung zählt, wenn sie in den letzten fünf Jahren vor dem Antrag lag
    und nicht nach Abs 3 unberücksichtigt bleibt. -/
def zaehlt (antrag : Nat) (alle : List Benutzung) (b : Benutzung) : Bool :=
  antrag ≤ b.monat + 60 && b.monat ≤ antrag && !unberuecksichtigt antrag alle b

/-- § 33a Abs 1: Die Marke kann gelöscht werden, soweit sie innerhalb der letzten fünf Jahre vor dem
    Antrag nicht ernsthaft benutzt wurde, es sei denn, der Markeninhaber kann die Nichtbenutzung
    rechtfertigen (Parameter `gerechtfertigt`). -/
def loeschbarWegenNichtbenutzung (antrag : Nat) (benutzungen : List Benutzung)
    (gerechtfertigt : Bool) : Bool :=
  !gerechtfertigt && !(benutzungen.any (zaehlt antrag benutzungen))

/-- § 34: Löschung wegen Bösgläubigkeit bei der Anmeldung (Parameter). -/
def loeschbarWegenBoesglaeubigkeit (boesglaeubig : Bool) : Bool := boesglaeubig

/-- Hilfssatz: Kommt eine weitere Benutzung hinzu, zählt jede Benutzung, die vorher zählte, weiter
    (die Ausnahme des § 33a Abs 3 greift nur ohne frühere Benutzung). -/
theorem zaehlt_mono (antrag : Nat) (c : Benutzung) (l : List Benutzung) (x : Benutzung)
    (h : zaehlt antrag l x = true) : zaehlt antrag (c :: l) x = true := by
  simp only [zaehlt, unberuecksichtigt, List.any_cons, Bool.and_eq_true, Bool.not_eq_true'] at h ⊢
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  refine ⟨⟨h1, h2⟩, ?_⟩
  cases hb : x.nachKenntnisVorbereitet && decide (antrag ≤ x.monat + 3) <;> simp_all

/-- Befund: Eine zusätzliche Benutzung macht die Löschung wegen Nichtbenutzung nie wahrscheinlicher:
    ist die Marke trotz der zusätzlichen Benutzung löschbar, war sie es auch ohne sie. -/
theorem zusaetzliche_benutzung_nie_schlechter (antrag : Nat) (c : Benutzung) (l : List Benutzung)
    (g : Bool) (h : loeschbarWegenNichtbenutzung antrag (c :: l) g = true) :
    loeschbarWegenNichtbenutzung antrag l g = true := by
  unfold loeschbarWegenNichtbenutzung at h ⊢
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at h ⊢
  refine ⟨h.1, ?_⟩
  have h2 := h.2
  rw [List.any_cons, Bool.or_eq_false_iff] at h2
  rw [Bool.eq_false_iff] at h2 ⊢
  intro hany
  obtain ⟨x, hx, hz⟩ := List.any_eq_true.mp hany
  have h3 : l.any (zaehlt antrag (c :: l)) = true :=
    List.any_eq_true.mpr ⟨x, hx, zaehlt_mono antrag c l x hz⟩
  rw [h2.2] at h3
  exact Bool.noConfusion h3

/-- Befund: Ohne jede Benutzung ist die Marke löschbar (außer die Nichtbenutzung ist gerechtfertigt);
    eine Benutzung im Jahr vor dem Antrag verhindert die Löschung. -/
theorem benutzung_verhindert_loeschung :
    loeschbarWegenNichtbenutzung 100 [] false = true ∧
    loeschbarWegenNichtbenutzung 100 [] true = false ∧
    loeschbarWegenNichtbenutzung 100 [⟨90, false⟩] false = false ∧
    loeschbarWegenNichtbenutzung 100 [⟨30, false⟩] false = true ∧
    loeschbarWegenNichtbenutzung 100 [⟨40, false⟩] false = false ∧
    loeschbarWegenNichtbenutzung 100 [⟨99, true⟩] false = true ∧
    loeschbarWegenNichtbenutzung 100 [⟨99, true⟩, ⟨50, false⟩] false = false := by
  decide

/-- Befund: Die Beweislast für die Benutzung trägt der Markeninhaber (§ 33a Abs 5; OGH RS0123518):
    behauptet der Beklagte das Erlöschen wegen Nichtbenutzung und beweist der Inhaber die Benutzung
    nicht, gilt der Löschungstatbestand. -/
def loeschungstatbestandGilt (beklagterBehauptetNichtbenutzung inhaberBeweistBenutzung : Bool) : Bool :=
  beklagterBehauptetNichtbenutzung && !inhaberBeweistBenutzung

theorem benutzung_unbewiesen :
    loeschungstatbestandGilt true false = true ∧ loeschungstatbestandGilt true true = false ∧
    loeschungstatbestandGilt false false = false := by
  decide

/-- § 58 Abs 1: Der Inhaber der älteren Marke kann sich der Benutzung der jüngeren (für die benutzten
    Waren oder Dienstleistungen) nicht mehr widersetzen, wenn er sie fünf aufeinanderfolgende Jahre
    (60 Monate) in Kenntnis geduldet hat, es sei denn, die Anmeldung der jüngeren Marke war
    bösgläubig. -/
def kannSichWidersetzen (duldungsMonate : Nat) (inKenntnis boesglaeubigeAnmeldung : Bool) : Bool :=
  !(60 ≤ duldungsMonate && inKenntnis) || boesglaeubigeAnmeldung

/-- Befund: Nach fünf Jahren Duldung in Kenntnis ist das Widersetzen verwirkt (außer bei
    Bösgläubigkeit); weniger Duldung oder Unkenntnis schadet nicht. -/
theorem verwirkung_fuenf_jahre :
    kannSichWidersetzen 60 true false = false ∧ kannSichWidersetzen 59 true false = true ∧
    kannSichWidersetzen 60 false false = true ∧ kannSichWidersetzen 60 true true = true := by
  decide

end AustrianLawLean.MarkSchG.Schutz
