import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Strafregistergesetz 1968: Benachrichtigung bei späterer Verurteilung (§ 7) und Vermerk eines anhängigen Verfahrens (§ 8 Abs 4)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, Gesetzesnummer 10002116. Dokumentnummern: § 2 `NOR40270695`,
§ 7 `NOR40154811`, § 8 `NOR40203064`.

Zitate:
* **§ 7 (Satz 1):** „Wird der Landespolizeidirektion Wien die neuerliche Verurteilung einer Person mitgeteilt, die bedingt
  verurteilt worden ist oder deren Strafe oder mit Freiheitsentziehung verbundene vorbeugende Maßnahme bedingt nachgesehen
  oder die bedingt entlassen worden ist, ohne daß bereits eine der im § 2 Abs. 1 Z 4 lit. a, e, f, i, j oder l vorgesehenen
  Entscheidungen mitgeteilt worden ist, so hat die Landespolizeidirektion Wien von der neuerlichen Verurteilung das für die
  in Betracht kommende Entscheidung zuständige ordentliche Gericht zu benachrichtigen.“
* **§ 8 Abs 4:** „Betrifft der Antrag gemäß Abs. 1 eine Verurteilung durch ein ausländisches Strafgericht oder eine sonstige
  sich darauf beziehende Entscheidung, Verfügung oder Mitteilung und kann über diesen aus Gründen, die nicht vom Antragsteller
  zu vertreten sind, nicht innerhalb von sechs Monaten nach dem Einlangen entschieden werden, so ist der Umstand des anhängigen
  Verfahrens über die Aufnahme der betreffenden Verurteilung oder der sonstigen sich darauf beziehenden Entscheidung, Verfügung
  oder Mitteilung bis zur rechtskräftigen Entscheidung über den Antrag im Strafregister zu vermerken“. Der Satz 2 des Absatzes
  lautet: „Der Antragsteller ist entsprechend in Kenntnis zu setzen.“
* **§ 2 Abs 1 Z 4 (Auszug, Buchstaben a, e, f, i, j, l):** „a) die nachträgliche Festsetzung einer Strafe; … e) den Widerruf
  einer bedingten Strafnachsicht oder der bedingten Nachsicht einer mit Freiheitsentziehung verbundenen vorbeugenden Maßnahme;
  f) die endgültige Nachsicht einer Strafe oder einer mit Freiheitsentziehung verbundenen vorbeugenden Maßnahme; … i) den
  Widerruf der bedingten Entlassung aus einer Freiheitsstrafe oder der bedingten Entlassung bei einer vorbeugenden Maßnahme;
  j) die endgültige Entlassung; … l) das endgültige Absehen von der Verhängung einer Strafe;“
  Die übrigen Buchstaben b, c, d, g, h, k, m und n stehen im Gesetz in derselben Ziffer (Bewährungshelfer, Begnadigung,
  Probezeit, Absehen von der Vollstreckung, bedingte Entlassung, Aufhebung einer Verurteilung, Tilgung, vorläufiges Absehen
  vom Strafvollzug); sie werden im Modell nur als Entscheidungen gezählt, die § 7 nicht ausschließen.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Zitate mit `zitate.py` geprüft (23. 12. 2026).

Modelliert werden zwei Regeln des Strafregisters, die ohne Kalender auskommen: die Benachrichtigung des Gerichts nach § 7
(`benachrichtigungPflicht`) und der Vermerk eines anhängigen Verfahrens nach § 8 Abs 4 (`vermerkPflicht`). Tatsachen sind
Eingaben ohne Voreinstellung (ob die Person bedingt verurteilt ist, ob die neue Verurteilung mitgeteilt wurde, ob
innerhalb von sechs Monaten entschieden werden kann, ob es um eine ausländische Verurteilung geht); Wertungen sind vom Typ `Wertung`.

## Geltungsbeginn

§ 2 gilt in der gelesenen Fassung seit dem 1. November 2025 (BGBl. I Nr. 65/2025); § 2 Abs 1 Z 4 war auch Gegenstand von
BGBl. I Nr. 161/2013 (erster Abs 12 des § 14, seit 1. Jänner 2014). Die erst mit ECRIS-TCN in Kraft tretenden Teile nennt § 14 Abs 17.
Modelliert ist das geltende Recht (Fassung 23. 12. 2026). Die Fassung von § 7 ist mit BGBl. I Nr. 161/2013 am 1. Jänner 2014
in Kraft getreten (Inkrafttretensbestimmung in § 14 Abs 12 StRegG). § 8 Abs 4 gilt in dieser Fassung seit dem 27. April 2012
(§ 14 Abs 10, BGBl. I Nr. 29/2012). Die
Buchstaben von § 2 Abs 1 Z 4 sind in der geltenden Fassung gelesen; ihre Fassungsgeschichte (BGBl. I Nr. 142/2009 seit
1. Jänner 2010 für Z 4) ist nicht vollständig nachgezeichnet.

Für Mitteilungen und Verfahren, die vor diesen Daten lagen, ist das Modell nicht geprüft: Die früheren Fassungen von § 7 und
§ 8 Abs 4 sind nicht gelesen.
`benachrichtigungPflicht` gibt für Mitteilungen vor dem 1. Jänner 2014 `none`, `vermerkPflicht` für Stichtage vor dem
27. April 2012 `offen`. An welchen Tag die Fassung anknüpft (Tag der Mitteilung bei § 7, Stichtag der Frage bei § 8 Abs 4),
ist eine Lesart. Die Sätze unten gelten für den Wortlaut ohne Datum (`benachrichtigungNachWortlaut`, `vermerkNachWortlaut`). Die Übergangsbestimmungen des § 15
(Bundespolizeidirektion Wien, Erfassung von Übermittlungen nach § 4 Abs 5) sind gelesen und betreffen die Modellregeln nicht.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

* **VwGH 2011/01/0186 (19. 4. 2012, Rechtssatz JWR_2011010186_20120419X01, ECLI:AT:VWGH:2012:2011010186.X01):** »Das in § 8
  Strafregistergesetz geregelte Rechtsschutzverfahren ermöglicht die Überprüfung der Zulässigkeit, Richtigkeit und Vollständigkeit
  einer Registereintragung zum Zeitpunkt der Antragstellung durch das Bundesministerium für Inneres. … Das Gesetz bietet jedoch
  keine Möglichkeit, im Rahmen eines solchen Feststellungsverfahrens … die Überprüfung der materiellen Richtigkeit des Strafurteils
  … herbeizuführen …«. Der Rechtssatz nennt das Bundesministerium für Inneres als entscheidende Stelle; nach geltendem § 8 Abs 2
  entscheidet die Landespolizeidirektion Wien. Der Rechtssatz betrifft damit eine frühere Fassung (nicht gelesen) und wird hier
  nur für den Umfang des Verfahrens nach § 8 genannt, nicht für die Zuständigkeit. Das Modell rechnet ihn nicht ein.
* **VwGH 2006/05/0076 (21. 3. 2007, JWR_2006050076_20070321X01):** Stammrechtssatz zum Umfang des Verfahrens nach § 8 (der Rechtssatz von 2012 gibt ihn ohne dessen letzten Satz
  wieder); Erkenntnis nicht gelesen.
  Ein Rechtsprechungssatz fehlt: Die gefundene Rechtsprechung betrifft den Umfang des Verfahrens, den das Modell nicht abbildet.

## Befunde

* **Ohne Bedingung keine Benachrichtigung (`ohne_bedingung`, `ohne_neue_verurteilung`, ausgewiesen):** § 7 setzt voraus, dass die Person
  bedingt verurteilt, bedingt nachgesehen oder bedingt entlassen ist und dass eine neue Verurteilung mitgeteilt wurde.
* **Eine bereits mitgeteilte ausschließende Entscheidung beendet die Pflicht (`ausschliessend_beendet_allgemein`):** Ist eine der
  Buchstaben a, e, f, i, j oder l in der Liste, entfällt die Benachrichtigung, gleich an welcher Stelle. Die übrigen Buchstaben
  beenden sie nicht (`ohne_ausschliessende_pflicht`; `bewaehrungshelfer_schliesst_nicht_aus` für lit b). Die Liste hält
  `ausschliessend_gdw` fest.
* **Weitere Mitteilungen können die Pflicht nur beenden (`mehr_mitteilung_nie_mehr_pflicht`):** Kommt zu einer Liste eine
  Entscheidung hinzu und besteht danach die Pflicht, bestand sie schon vorher.
* **Feststehende Ausschlüsse schlagen offen (`vermerk_inland_nein`, `vermerk_innerhalb_nein`, `vermerk_nicht_anhaengig_nein`, `vermerk_feststehend_nein`):**
  Ist die Verurteilung inländisch, kann innerhalb von sechs Monaten entschieden werden oder das Verfahren nicht mehr anhängig, ergibt die Vermerkpflicht `nein`,
  auch wenn die Wertung offen ist. Sonst ist das Ergebnis die Wertung ‚nicht vom
  Antragsteller zu vertreten‘ selbst (`vermerk_sonst_wertung`). Diese Sätze entfalten nur die Definition (ausgewiesen).

## Nicht modelliert

* **Die Frist von sechs Monaten** rechnet das Modell nicht: `innerhalbEntscheidbar` ist eine Tatsache, die der Aufrufer
  bestimmt (auch eine vorausschauende: ob noch rechtzeitig entschieden werden kann). Zählweise (ab Einlangen, vollendete Monate, Verschiebung eines Endes auf einen Werktag) ist offen und nicht im Modell.
* **§ 4 Abs 1 und 2** (Mitteilungen der Gerichte über Entschließungen und den Vollzug): nicht modelliert. § 2 Abs 2 (als getilgt
  geltende Altverurteilungen) steht in `StRegG.Aufnahme`.
* **Annahmen zu § 7:** Die Liste `bereitsMitgeteilt` enthält nur Entscheidungen zu der betreffenden bedingten Verurteilung.
  Ob eine Entscheidung zu einer anderen Verurteilung die Pflicht beendet, ist offen und nicht im Modell. Ob ausländische
  Entscheidungen nach § 2 Abs 1 Z 6 als ‚in Z 4 vorgesehen‘ zählen, ist ebenfalls offen.
  Lesart nach dem Wortlaut: Jede schon mitgeteilte Entscheidung a, e, f, i, j oder l zu dieser Verurteilung schließt aus, auch
  wenn später eine andere Maßnahme (etwa eine bedingte Entlassung nach einem Widerruf, lit e) noch widerrufen werden könnte.
* **Entschließungen des Bundespräsidenten:** § 8 Abs 1 nennt sie, Abs 4 nennt nur ‚Entscheidung, Verfügung oder Mitteilung‘.
  Ob der Vermerk sie erfasst, ist nicht modelliert.
* **Annahmen zu § 8 Abs 4:** Der Antrag betrifft keinen Eintrag nach § 2 Abs 1 Z 9 (§ 8 Abs 1 Satz 2); das ist Teil der Eingabe
  `auslaendisch`. `anhaengig` ist die Tatsache, dass über den Antrag noch nicht rechtskräftig entschieden ist.
* **§ 8 Abs 4 Satz 2** (Verständigung des Antragstellers): nicht modelliert.
* **Frühere Fassungen von § 7 und § 8 Abs 4** (vor 1. 1. 2014 bzw. 27. 4. 2012): nicht gelesen, siehe Geltungsbeginn.
* **§ 8 Abs 1 bis 3 und 5** (Antragsrecht, Berichtigung, Widerspruchsrecht): nicht modelliert; die Ausnahme für § 2 Abs 1 Z 9
  ist als Annahme oben genannt.
* **Die Buchstaben b, c, d, g, h, k, m und n** als eigene Entscheidungstatbestände: nur als Aufzählung im Modell. Die
  Wirkung der Entscheidungen auf die Pflicht ist nur für a, e, f, i, j und l modelliert.
* **Fassung:** Gerechnet wird das geltende Recht. Die Novelle BGBl. I Nr. 65/2025 nennt in § 3a, § 9 Abs 3, § 10b Abs 1 und § 10c
  einen Tag, der noch bekanntzumachen ist (ECRIS-TCN); §§ 2, 7 und 8 sind davon nach dem RIS-Text nicht betroffen.
-/
-- Modultabelle: §§ 2, 7, 8 StRegG (Benachrichtigung des Gerichts, Vermerk eines anhängigen Verfahrens) | `ausschliessend_beendet_allgemein`, `mehr_mitteilung_nie_mehr_pflicht`

namespace AustrianLawLean.StRegG.Mitteilungen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Entscheidungen nach § 2 Abs 1 Z 4 StRegG, Buchstaben a bis n (Nummern wie im Gesetz). -/
inductive Entscheidung where
  /-- lit a: die nachträgliche Festsetzung einer Strafe. -/
  | a
  /-- lit b: die nachträgliche Bestellung eines Bewährungshelfers oder die Aufhebung der Bewährungshilfe. -/
  | b
  /-- lit c: die Begnadigung, Milderung, Umwandlung oder Neubemessung einer Strafe. -/
  | c
  /-- lit d: die Verlängerung einer Probezeit. -/
  | d
  /-- lit e: den Widerruf einer bedingten Strafnachsicht oder der bedingten Nachsicht einer vorbeugenden Maßnahme. -/
  | e
  /-- lit f: die endgültige Nachsicht einer Strafe oder einer vorbeugenden Maßnahme. -/
  | f
  /-- lit g: das Absehen von der Vollstreckung einer Freiheitsstrafe. -/
  | g
  /-- lit h: die bedingte Entlassung aus einer Freiheitsstrafe oder darüber, dass die Gefährlichkeit, gegen die sich die Maßnahme richtet, nicht mehr besteht, oder die bedingte Entlassung aus einer vorbeugenden Maßnahme. -/
  | h
  /-- lit i: den Widerruf der bedingten Entlassung. -/
  | i
  /-- lit j: die endgültige Entlassung. -/
  | j
  /-- lit k: die Aufhebung oder Änderung einer Verurteilung oder späteren Entscheidung. -/
  | k
  /-- lit l: das endgültige Absehen von der Verhängung einer Strafe. -/
  | l
  /-- lit m: die Tilgung einer Verurteilung. -/
  | m
  /-- lit n: das vorläufige Absehen vom Strafvollzug und den Vollzug der Reststrafe. -/
  | n
  deriving DecidableEq, Repr

/-- § 7 Satz 1 StRegG: die Entscheidungen a, e, f, i, j und l. Ist eine davon schon mitgeteilt, unterbleibt die Benachrichtigung. -/
def ausschliessend : Entscheidung → Bool
  | .a | .e | .f | .i | .j | .l => true
  | _ => false

/-- § 7 Satz 1 StRegG. `bedingt`: die Person ist bedingt verurteilt, bedingt nachgesehen oder bedingt entlassen (Tatsache).
    `neueVerurteilung`: die neuerliche Verurteilung ist der Landespolizeidirektion mitgeteilt (Tatsache).
    `bereitsMitgeteilt`: die schon mitgeteilten Entscheidungen. Ergebnis `true`: die Landespolizeidirektion benachrichtigt das Gericht. -/
def benachrichtigungNachWortlaut (bedingt neueVerurteilung : Bool) (bereitsMitgeteilt : List Entscheidung) : Bool :=
  bedingt && neueVerurteilung && !(bereitsMitgeteilt.any ausschliessend)

/-- § 8 Abs 4 StRegG. `auslaendisch`: der Antrag betrifft eine Verurteilung durch ein ausländisches Strafgericht oder eine
    sonstige sich darauf beziehende Entscheidung, Verfügung oder Mitteilung und nicht einen Eintrag nach § 2 Abs 1 Z 9 (Tatsache).
    `nichtVomAntragstellerZuVertreten`: die Gründe der Verzögerung sind nicht vom Antragsteller zu vertreten (Wertung).
    `innerhalbEntscheidbar`: über den Antrag kann innerhalb von sechs Monaten nach dem Einlangen entschieden werden (Tatsache; die
    Frist rechnet das Modell nicht). Ein frisch eingelangter Antrag, über den noch rechtzeitig entschieden werden kann, ist also
    `true`, auch wenn noch keine Entscheidung ergangen ist. `anhaengig`: über den Antrag ist noch nicht rechtskräftig entschieden
    (Tatsache). Ergebnis: Vermerk des anhängigen Verfahrens im Strafregister. Feststehende Ausschlüsse gehen vor der Wertung. -/
def vermerkNachWortlaut (auslaendisch : Bool) (nichtVomAntragstellerZuVertreten : Wertung) (innerhalbEntscheidbar anhaengig : Bool) :
    Wertung :=
  if !auslaendisch then .nein
  else if innerhalbEntscheidbar then .nein
  else if !anhaengig then .nein
  else nichtVomAntragstellerZuVertreten

/-! ## Beispiele und Sätze zu § 7 -/

-- Grundfall: bedingt verurteilt, neue Verurteilung mitgeteilt, noch keine Entscheidung mitgeteilt: Benachrichtigung.
example : benachrichtigungNachWortlaut true true [] = true := rfl

-- Grenzfall: die Entscheidung a (nachträgliche Festsetzung einer Strafe) ist schon mitgeteilt: keine Benachrichtigung.
example : benachrichtigungNachWortlaut true true [.a] = false := rfl

/-- Grenzfall: die Entscheidung b (Bewährungshelfer) ist nicht ausschließend: Benachrichtigung trotz Mitteilung (ausgewiesen). -/
theorem bewaehrungshelfer_schliesst_nicht_aus : benachrichtigungNachWortlaut true true [.b] = true := rfl

-- Beispiel: lit l an zweiter Stelle der Liste.
example : benachrichtigungNachWortlaut true true [.d, .l, .m] = false := rfl

/-- Die ausschließenden Entscheidungen sind genau a, e, f, i, j und l (ausgewiesen). -/
theorem ausschliessend_gdw (x : Entscheidung) : ausschliessend x = true ↔ x ∈ [.a, .e, .f, .i, .j, .l] := by
  cases x <;> decide

/-- Ohne Bedingung entfällt die Benachrichtigung für jede Liste und jede Mitteilung (ausgewiesen). -/
theorem ohne_bedingung (n : Bool) (l : List Entscheidung) : benachrichtigungNachWortlaut false n l = false := by
  simp [benachrichtigungNachWortlaut]

/-- Ohne neue Verurteilung entfällt die Benachrichtigung (ausgewiesen). -/
theorem ohne_neue_verurteilung (b : Bool) (l : List Entscheidung) : benachrichtigungNachWortlaut b false l = false := by
  simp [benachrichtigungNachWortlaut]

/-- Gleich an welcher Stelle der Liste eine der Entscheidungen a, e, f, i, j, l steht, entfällt die Benachrichtigung. -/
theorem ausschliessend_beendet_allgemein (b n : Bool) (l : List Entscheidung) (x : Entscheidung) (hx : x ∈ l)
    (h : ausschliessend x = true) : benachrichtigungNachWortlaut b n l = false := by
  have hany : l.any ausschliessend = true := List.any_eq_true.mpr ⟨x, hx, h⟩
  simp [benachrichtigungNachWortlaut, hany]

/-- Ist keine mitgeteilte Entscheidung ausschließend, besteht die Pflicht (bei Bedingung und neuer Verurteilung). -/
theorem ohne_ausschliessende_pflicht (l : List Entscheidung) (h : ∀ x ∈ l, ausschliessend x = false) :
    benachrichtigungNachWortlaut true true l = true := by
  have hany : l.any ausschliessend = false := List.any_eq_false.mpr (fun x hx => by simp [h x hx])
  simp [benachrichtigungNachWortlaut, hany]

example : benachrichtigungNachWortlaut true true [.b, .d] = true := ohne_ausschliessende_pflicht _ (by decide)

/-- Weitere mitgeteilte Entscheidungen können die Pflicht nur beenden, nie begründen: Besteht sie bei der größeren Liste,
    bestand sie auch bei der kleineren. -/
theorem mehr_mitteilung_nie_mehr_pflicht (b n : Bool) (l l' : List Entscheidung) (hl : ∀ x ∈ l, x ∈ l')
    (h : benachrichtigungNachWortlaut b n l' = true) : benachrichtigungNachWortlaut b n l = true := by
  simp only [benachrichtigungNachWortlaut, Bool.and_eq_true, Bool.not_eq_true', List.any_eq_false] at h ⊢
  exact ⟨h.1, fun x hx => h.2 x (hl x hx)⟩

example : benachrichtigungNachWortlaut true true [.b] = true :=
  mehr_mitteilung_nie_mehr_pflicht true true [.b] [.b, .d] (by decide) (by decide)

/-! ## Beispiele und Sätze zu § 8 Abs 4 -/

-- Ausländische Verurteilung, Verzögerung nicht vom Antragsteller zu vertreten, nicht innerhalb von sechs Monaten entscheidbar, noch anhängig: Vermerk.
example : vermerkNachWortlaut true .ja false true = .ja := rfl

-- Dieselbe Lage, aber der Antragsteller hat die Verzögerung selbst zu vertreten: kein Vermerk.
example : vermerkNachWortlaut true .nein false true = .nein := rfl

-- Dieselbe Lage ohne Entscheidung über die Wertung: offen, nicht Vermerk.
example : vermerkNachWortlaut true .offen false true = .offen := rfl

-- Gleiche Lage, aber rechtskräftig entschieden: kein Vermerk mehr, auch bei Wertung ja.
example : vermerkNachWortlaut true .ja false false = .nein := rfl

/-- Inländische Verurteilung: kein Vermerk, auch wenn die Wertung offen ist. (Ausgewiesen.) -/
theorem vermerk_inland_nein (w : Wertung) (i a : Bool) : vermerkNachWortlaut false w i a = .nein := by
  simp [vermerkNachWortlaut]

/-- Kann innerhalb von sechs Monaten entschieden werden: kein Vermerk, auch wenn die Wertung ja ist. (Ausgewiesen.) -/
theorem vermerk_innerhalb_nein (w : Wertung) (a anh : Bool) : vermerkNachWortlaut a w true anh = .nein := by
  cases a <;> cases anh <;> simp [vermerkNachWortlaut]

/-- Ist das Verfahren nicht mehr anhängig, entfällt der Vermerk, auch bei Wertung ja. (Ausgewiesen.) -/
theorem vermerk_nicht_anhaengig_nein (w : Wertung) (a i : Bool) : vermerkNachWortlaut a w i false = .nein := by
  cases a <;> cases i <;> simp [vermerkNachWortlaut]

/-- Feststehende Ausschlüsse schlagen offen: ist einer der drei Ausschlüsse erfüllt, ist das Ergebnis `nein`, nie offen. (Ausgewiesen.) -/
theorem vermerk_feststehend_nein (w : Wertung) (a i anh : Bool) (h : a = false ∨ i = true ∨ anh = false) :
    vermerkNachWortlaut a w i anh = .nein := by
  rcases h with h | h | h
  · simp [vermerkNachWortlaut, h]
  · simp [vermerkNachWortlaut, h]
  · simp [vermerkNachWortlaut, h]

/-- Sonst entscheidet allein die Wertung (ausgewiesen). -/
theorem vermerk_sonst_wertung (w : Wertung) : vermerkNachWortlaut true w false true = w := rfl

/-! ## Mit Stichtag -/

/-- § 7 Satz 1 mit § 14 Abs 12 StRegG (Inkrafttreten am 1. Jänner 2014). `mitgeteiltAm`: der Tag, an dem die neuerliche
    Verurteilung mitgeteilt wird. **Lesart:** An diesen Tag knüpft das Modell die Fassung; eine Übergangsregel zu § 7 nennt
    § 14 Abs 12 nicht. Vor dem 1. Jänner 2014 ist das Ergebnis `none`, weil die frühere Fassung nicht gelesen ist. -/
def benachrichtigungPflicht (mitgeteiltAm : Datum) (bedingt neueVerurteilung : Bool)
    (bereitsMitgeteilt : List Entscheidung) : Option Bool :=
  if Datum.lt mitgeteiltAm ⟨2014, 1, 1⟩ then none
  else some (benachrichtigungNachWortlaut bedingt neueVerurteilung bereitsMitgeteilt)

/-- § 8 Abs 4 mit § 14 Abs 10 StRegG (Inkrafttreten am 27. April 2012). `stichtag`: der Tag, für den nach dem Vermerk gefragt
    wird (**Lesart**). Vor dem 27. April 2012 ist das Ergebnis `offen`, weil die frühere Fassung nicht gelesen ist. -/
def vermerkPflicht (stichtag : Datum) (auslaendisch : Bool) (nichtVomAntragstellerZuVertreten : Wertung)
    (innerhalbEntscheidbar anhaengig : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2012, 4, 27⟩ then .offen
  else vermerkNachWortlaut auslaendisch nichtVomAntragstellerZuVertreten innerhalbEntscheidbar anhaengig

-- Grenztage zu § 7: am 31. Dezember 2013 keine Antwort, ab 1. Jänner 2014 die Regel.
example : benachrichtigungPflicht ⟨2013, 12, 31⟩ true true [] = none := by decide
example : benachrichtigungPflicht ⟨2014, 1, 1⟩ true true [] = some true := by decide

-- Grenztage zu § 8 Abs 4: am 26. April 2012 offen, ab 27. April 2012 die Regel.
example : vermerkPflicht ⟨2012, 4, 26⟩ true .ja false true = .offen := by decide
example : vermerkPflicht ⟨2012, 4, 27⟩ true .ja false true = .ja := by decide

/-- Vor 1. 1. 2014: keine Aussage, für alle Eingaben (ausgewiesen). -/
theorem benachrichtigung_vor_2014 (d : Datum) (b n : Bool) (l : List Entscheidung) (h : Datum.lt d ⟨2014, 1, 1⟩ = true) :
    benachrichtigungPflicht d b n l = none := by simp [benachrichtigungPflicht, h]

/-- Ab 1. 1. 2014: der Wortlaut des § 7, für alle Eingaben (ausgewiesen). -/
theorem benachrichtigung_ab_2014 (d : Datum) (b n : Bool) (l : List Entscheidung) (h : Datum.lt d ⟨2014, 1, 1⟩ = false) :
    benachrichtigungPflicht d b n l = some (benachrichtigungNachWortlaut b n l) := by simp [benachrichtigungPflicht, h]

/-- Vor 27. 4. 2012: offen, für alle Eingaben (ausgewiesen). -/
theorem vermerk_vor_april_2012 (d : Datum) (a i anh : Bool) (w : Wertung) (h : Datum.lt d ⟨2012, 4, 27⟩ = true) :
    vermerkPflicht d a w i anh = .offen := by simp [vermerkPflicht, h]

/-- Ab 27. 4. 2012: der Wortlaut des § 8 Abs 4, für alle Eingaben (ausgewiesen). -/
theorem vermerk_ab_april_2012 (d : Datum) (a i anh : Bool) (w : Wertung) (h : Datum.lt d ⟨2012, 4, 27⟩ = false) :
    vermerkPflicht d a w i anh = vermerkNachWortlaut a w i anh := by simp [vermerkPflicht, h]

example : benachrichtigungPflicht ⟨2013, 6, 1⟩ true true [] = none := benachrichtigung_vor_2014 _ _ _ _ (by decide)
example : benachrichtigungPflicht ⟨2026, 12, 23⟩ true true [] = some true := benachrichtigung_ab_2014 _ _ _ _ (by decide)
example : vermerkPflicht ⟨2011, 1, 1⟩ true .ja false true = .offen := vermerk_vor_april_2012 _ _ _ _ _ (by decide)
example : vermerkPflicht ⟨2026, 12, 23⟩ true .ja false true = .ja := vermerk_ab_april_2012 _ _ _ _ _ (by decide)

end AustrianLawLean.StRegG.Mitteilungen
