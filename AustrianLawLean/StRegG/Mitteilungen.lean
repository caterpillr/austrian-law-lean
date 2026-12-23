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
  oder Mitteilung bis zur rechtskräftigen Entscheidung über den Antrag im Strafregister zu vermerken.“
* **§ 2 Abs 1 Z 4 (Auszug, Buchstaben a, e, f, i, j, l):** „a) die nachträgliche Festsetzung einer Strafe; … e) den Widerruf
  einer bedingten Strafnachsicht oder der bedingten Nachsicht einer mit Freiheitsentziehung verbundenen vorbeugenden Maßnahme;
  f) die endgültige Nachsicht einer Strafe oder einer mit Freiheitsentziehung verbundenen vorbeugenden Maßnahme; … i) den
  Widerruf der bedingten Entlassung aus einer Freiheitsstrafe oder der bedingten Entlassung bei einer vorbeugenden Maßnahme;
  j) die endgültige Entlassung; … l) das endgültige Absehen von der Verhängung einer Strafe;“
  Die übrigen Buchstaben b, c, d, g, h, k, m und n stehen im Gesetz in derselben Ziffer (Bewährungshelfer, Begnadigung,
  Probezeit, Absehen von der Vollstreckung, bedingte Entlassung, Aufhebung einer Verurteilung, Tilgung, vorläufiges Absehen
  vom Strafvollzug); sie werden im Modell nur als Entscheidungen gezählt, die § 7 nicht ausschließen.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Wörtlich geprüft gegen den RIS-Text: offen (siehe
PR-Text; Prüfung über `zitate.py` steht aus).

Modelliert werden zwei Regeln des Strafregisters, die ohne Kalender auskommen: die Benachrichtigung des Gerichts nach § 7
(`benachrichtigungPflicht`) und der Vermerk eines anhängigen Verfahrens nach § 8 Abs 4 (`vermerkPflicht`). Tatsachen sind
Eingaben ohne Voreinstellung (ob die Person bedingt verurteilt ist, ob die neue Verurteilung mitgeteilt wurde, ob die
Frist von sechs Monaten gehalten ist, ob es um eine ausländische Verurteilung geht); Wertungen sind vom Typ `Wertung`.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

* **VwGH 2011/01/0186 (19. 4. 2012, Rechtssatz JWR_2011010186_20120419X01, ECLI:AT:VWGH:2012:2011010186.X01):** »Das in § 8
  Strafregistergesetz geregelte Rechtsschutzverfahren ermöglicht die Überprüfung der Zulässigkeit, Richtigkeit und Vollständigkeit
  einer Registereintragung zum Zeitpunkt der Antragstellung durch das Bundesministerium für Inneres. … Das Gesetz bietet jedoch
  keine Möglichkeit, im Rahmen eines solchen Feststellungsverfahrens … die Überprüfung der materiellen Richtigkeit des Strafurteils
  … herbeizuführen …«. Der Rechtssatz nennt das Bundesministerium für Inneres als entscheidende Stelle; nach geltendem § 8 Abs 2
  entscheidet die Landespolizeidirektion Wien. Der Rechtssatz betrifft damit eine frühere Fassung (nicht gelesen) und wird hier
  nur für den Umfang des Verfahrens nach § 8 genannt, nicht für die Zuständigkeit. Das Modell rechnet ihn nicht ein.
* **VwGH 2006/05/0076 (21. 3. 2007, JWR_2006050076_20070321X01):** derselbe Wortlaut zu § 8; Erkenntnis nicht gelesen.

## Befunde

* **Ohne Bedingung keine Benachrichtigung (`ohne_bedingung`, `ohne_neue_verurteilung`):** § 7 setzt voraus, dass die Person
  bedingt verurteilt, bedingt nachgesehen oder bedingt entlassen ist und dass eine neue Verurteilung mitgeteilt wurde.
* **Eine bereits mitgeteilte ausschließende Entscheidung beendet die Pflicht (`ausschliessend_beendet`):** Ist eine der
  Buchstaben a, e, f, i, j oder l schon mitgeteilt, entfällt die Benachrichtigung; die übrigen Buchstaben tun das nicht
  (`bewaehrungshelfer_schliesst_nicht_aus`).
* **Weitere Mitteilungen können die Pflicht nur beenden (`mehr_mitteilung_nie_mehr_pflicht`):** Kommt zu einer Liste eine
  Entscheidung hinzu und besteht danach die Pflicht, bestand sie schon vorher.
* **Feststehende Ausschlüsse schlagen offen (`vermerk_feststehend_nicht_offen`):** Ist die Verurteilung inländisch oder ist die
  Frist eingehalten, ergibt die Vermerkpflicht `nein`, auch wenn die Wertung offen ist. Erst dann entscheidet die Wertung
  „nicht vom Antragsteller zu vertreten“.

## Nicht modelliert

* **Die Frist von sechs Monaten** rechnet das Modell nicht: `innerhalbSechsMonaten` ist eine Tatsache, die der Aufrufer
  bestimmt. Zählweise (ab Einlangen, vollendete Monate, Verschiebung eines Endes auf einen Werktag) ist offen und nicht im Modell.
* **§ 7 Satz 2 und § 2 Abs 2 bis 4** (Mitteilungen über den Vollzug und das Ende der Strafe, Zuständigkeit der Gerichte):
  nicht modelliert.
* **§ 8 Abs 1 bis 3 und 5** (Antragsrecht, Berichtigung, Widerspruchsrecht): nicht modelliert; § 8 Abs 1 nimmt die Einträge
  nach § 2 Abs 1 Z 9 aus, das Modell hat keinen eigenen Satz dazu.
* **Die Buchstaben b, c, d, g, h, k, m und n** als eigene Entscheidungstatbestände: nur als Aufzählung im Modell.
* **Fassung:** Gerechnet wird das geltende Recht. Die Novelle BGBl. I Nr. 65/2025 nennt in § 3a, § 9 Abs 3, § 10b Abs 1 und § 10c
  einen Tag, der noch bekanntzumachen ist (ECRIS-TCN); §§ 2, 7 und 8 sind davon nach dem RIS-Text nicht betroffen.
-/

namespace AustrianLawLean.StRegG.Mitteilungen

open AustrianLawLean.Grundlagen.Wertung

/-- Entscheidungen nach § 2 Abs 1 Z 4 StRegG, Buchstaben a bis n (Nummern wie im Gesetz). -/
inductive Entscheidung where
  /-- lit a: die nachträgliche Festsetzung einer Strafe. -/
  | a
  /-- lit b: die nachträgliche Bestellung oder Aufhebung eines Bewährungshelfers. -/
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
  /-- lit h: die bedingte Entlassung aus einer Freiheitsstrafe oder einer vorbeugenden Maßnahme. -/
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
def benachrichtigungPflicht (bedingt neueVerurteilung : Bool) (bereitsMitgeteilt : List Entscheidung) : Bool :=
  bedingt && neueVerurteilung && !(bereitsMitgeteilt.any ausschliessend)

/-- § 8 Abs 4 StRegG. `auslaendisch`: der Antrag betrifft eine ausländische Verurteilung oder eine sich darauf beziehende
    Entscheidung (Tatsache). `nichtVomAntragstellerZuVertreten`: die Verzögerung ist nicht vom Antragsteller zu vertreten
    (Wertung). `innerhalbSechsMonaten`: die Entscheidung ist innerhalb von sechs Monaten nach dem Einlangen ergangen
    (Tatsache; die Zählweise der Frist nimmt das Modell nicht vor). Ergebnis: Vermerk des anhängigen Verfahrens im Strafregister.
    Feststehende Ausschlüsse (inländisch, rechtzeitig) gehen vor der Wertung. -/
def vermerkPflicht (auslaendisch : Bool) (nichtVomAntragstellerZuVertreten : Wertung) (innerhalbSechsMonaten : Bool) : Wertung :=
  if !auslaendisch then .nein
  else if innerhalbSechsMonaten then .nein
  else nichtVomAntragstellerZuVertreten

/-! ## Beispiele und Sätze zu § 7 -/

-- Grundfall: bedingt verurteilt, neue Verurteilung mitgeteilt, noch keine Entscheidung mitgeteilt: Benachrichtigung.
example : benachrichtigungPflicht true true [] = true := rfl

-- Grenzfall: die Entscheidung a (nachträgliche Festsetzung einer Strafe) ist schon mitgeteilt: keine Benachrichtigung.
example : benachrichtigungPflicht true true [.a] = false := rfl

/-- Grenzfall: die Entscheidung b (Bewährungshelfer) ist nicht ausschließend: Benachrichtigung trotz Mitteilung. -/
theorem bewaehrungshelfer_schliesst_nicht_aus : benachrichtigungPflicht true true [.b] = true := rfl

/-- Der Ausschluss wirkt, gleich an welcher Stelle der Liste die ausschließende Entscheidung steht. -/
theorem ausschliessend_beendet : benachrichtigungPflicht true true [.d, .l, .m] = false := rfl

/-- Ohne Bedingung entfällt die Benachrichtigung für jede Liste und jede Mitteilung. -/
theorem ohne_bedingung (n : Bool) (l : List Entscheidung) : benachrichtigungPflicht false n l = false := by
  simp [benachrichtigungPflicht]

/-- Ohne neue Verurteilung entfällt die Benachrichtigung. -/
theorem ohne_neue_verurteilung (b : Bool) (l : List Entscheidung) : benachrichtigungPflicht b false l = false := by
  simp [benachrichtigungPflicht]

/-- Eine zusätzlich mitgeteilte Entscheidung kann die Pflicht nur beenden, nie begründen. -/
theorem mehr_mitteilung_nie_mehr_pflicht (b n : Bool) (x : Entscheidung) (l : List Entscheidung)
    (h : benachrichtigungPflicht b n (x :: l) = true) : benachrichtigungPflicht b n l = true := by
  cases b <;> cases n <;> cases x <;> simp_all [benachrichtigungPflicht, ausschliessend]

/-! ## Beispiele und Sätze zu § 8 Abs 4 -/

-- Ausländische Verurteilung, Verzögerung nicht vom Antragsteller zu vertreten, nach mehr als sechs Monaten: Vermerk.
example : vermerkPflicht true .ja false = .ja := rfl

-- Dieselbe Lage, aber der Antragsteller hat die Verzögerung selbst verursacht: kein Vermerk.
example : vermerkPflicht true .nein false = .nein := rfl

-- Dieselbe Lage ohne Entscheidung über die Wertung: offen, nicht Vermerk.
example : vermerkPflicht true .offen false = .offen := rfl

/-- Inländische Verurteilung: kein Vermerk, auch wenn die Wertung offen ist. -/
theorem vermerk_inland_nein (w : Wertung) (i : Bool) : vermerkPflicht false w i = .nein := by
  simp [vermerkPflicht]

/-- Entscheidung innerhalb von sechs Monaten: kein Vermerk, auch wenn die Wertung ja ist. -/
theorem vermerk_innerhalb_nein (w : Wertung) (a : Bool) : vermerkPflicht a w true = .nein := by
  cases a <;> simp [vermerkPflicht]

/-- Feststehende Ausschlüsse schlagen offen: ist einer der beiden Ausschlüsse erfüllt, ist das Ergebnis nie offen. -/
theorem vermerk_feststehend_nicht_offen (w : Wertung) (a i : Bool) (h : a = false ∨ i = true) :
    vermerkPflicht a w i ≠ .offen := by
  rcases h with h | h
  · simp [vermerkPflicht, h]
  · simp [vermerkPflicht, h]

end AustrianLawLean.StRegG.Mitteilungen
