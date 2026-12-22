import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KGEG.Hoehe

/-!
# Kriegsgefangenenentschädigung: Personenkreis und Ausschluss (§§ 1, 2 KGEG)

Fassung: RIS, Fassung vom 20. Dezember 2026, CC BY 4.0. Kriegsgefangenenentschädigungsgesetz (KGEG), Gesetzesnummer 20001054:
§ 1 (`NOR40028679`, seit 1. 1. 2002 in dieser Fassung, BGBl. I Nr. 40/2002), § 2 (`NOR40013643`, seit 1. 1. 2001). Zitate:

* **§ 1:** „Österreichische Staatsbürger, die 1. im Verlauf des Ersten oder Zweiten Weltkrieges in Kriegsgefangenschaft gerieten, oder
  2. im Verlauf des Zweiten Weltkrieges oder während der Zeit der Besetzung Österreichs durch die Alliierten Mächte von einer
  ausländischen Macht aus politischen oder militärischen Gründen festgenommen und angehalten wurden, oder 3. sich auf Grund politischer
  Verfolgung oder drohender politischer Verfolgung im Sinne des Opferfürsorgegesetzes, BGBl. Nr. 183/1947, außerhalb des Gebietes der
  Republik Österreich befanden und aus den in Z 2 angeführten Gründen von einer ausländischen Macht festgenommen und nach Beginn des
  Zweiten Weltkrieges angehalten wurden, haben Anspruch auf eine Leistung nach Maßgabe der Bestimmungen dieses Bundesgesetzes.“
* **§ 2:** „Von der in diesem Bundesgesetz vorgesehenen Geldleistung sind Personen ausgeschlossen, deren Verhalten in Wort oder Tat
  mit den Gedanken und Zielen eines freien, demokratischen Österreich unvereinbar war.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
* **Eingaben je Merkmal, ohne Voreinstellung.** Tatsachen (Staatsbürgerschaft, Kriegsgefangenschaft, Festnahme und Anhaltung im
  genannten Zeitraum) sind Pflichtfelder; ‚aus politischen oder militärischen Gründen‘ und der Aufenthalt auf Grund politischer
  Verfolgung im Sinne des Opferfürsorgegesetzes sind Wertungen.
* **§ 2 ist eine Wertung.** Ob das Verhalten „mit den Gedanken und Zielen eines freien, demokratischen Österreich unvereinbar“ war,
  entscheidet das Modell nicht. Es nimmt den Ausgang als Eingabe (`ja`, `nein`, `offen`). Ein Ausschluss, der feststeht, wirkt also
  wie ein Ausschluss; ist er offen, bleibt das Ergebnis offen.
* **Die Gründe der Z 3** (‚aus den in Z 2 angeführten Gründen‘) sind ein eigenes Feld `gruendeZ3`, weil es um eine andere
  Festnahme gehen kann.

## Befunde

* **Ohne Staatsbürgerschaft gibt es keinen Anspruch, auch wenn § 2 offen ist (`ausland_feststehend`):** Die Staatsbürgerschaft
  steht fest; dann entscheidet der Personenkreis, bevor die offene Wertung des § 2 zählt. Feststehend schlägt offen.
* **Ein feststehender Ausschluss nach § 2 ergibt ‚ausgeschlossen‘, ein offener ‚offen‘ (`ausschluss_ja_ausgeschlossen`):** Wer die Wertung ‚ja‘ hat, bekommt ‚ausgeschlossen‘;
  wer ‚offen‘ hat und zum Personenkreis gehört, bekommt ‚offen‘
  (`ausschluss_offen_offen`), und nicht ‚betrag‘.
* **Z 2 allein genügt für den Personenkreis (`ein_grund_genuegt`, ausgewiesen):** Sind die Staatsbürgerschaft, die Festnahme nach
  Z 2 und deren Gründe gegeben, ist der Personenkreis erfüllt, gleich was zu Z 1 und Z 3 eingegeben ist.

## Rechtsprechung

OGH-Rechtssätze zu § 1 KGEG, abgefragt am 22. 12. 2026 (RIS-Web, Justiz, ‚KGEG §1‘: sechs Rechtssätze; ‚KGEG §4‘ und VwGH zu
§§ 1, 4: keine Treffer). Die zugehörigen Entscheidungstexte sind nicht gelesen.

* RS0117915 (ECLI:AT:OGH0002:2003:RS0117915): »Ein Leistungsanspruch nach dem Kriegsgefangenenentschädigungsgesetz setzt den aufrechten Besitz der österreichischen Staatsbürgerschaft voraus.« Die Eingabe `oesterreicherin` meint daher die aufrechte Staatsbürgerschaft, nicht bloß eine frühere.
* RS0116513 (ECLI:AT:OGH0002:2002:RS0116513, zu § 1 idF BGBl. I Nr. 40/2002): § 1 ist eine Einschränkung auf Personen, die schon während der Gefangenschaft österreichische Staatsbürger waren, nicht zu entnehmen. Das Modell fragt danach nicht.
* RS0116514 (ECLI:AT:OGH0002:2002:RS0116514, zu § 1 idF BGBl. I Nr. 40/2002): Erfasst sind nicht nur Festnahmen und Anhaltungen durch fremde Staaten, sondern auch durch Organisationen wie Partisanen oder Aufständische. Das gehört zu den Eingaben `festgenommenZ2` und `festgenommenZ3`.
* RS0119500 (ECLI:AT:OGH0002:2004:RS0119500, zu § 1 idF BGBl. I Nr. 40/2002): »Das Deutsche Reich stellt keine ausländische Macht im Sinn des § 1 Z 2 KGEG dar« (Fall: vom NS-Regime deportierte Kärntner Slowenen). Auch das ist beim Eingeben zu beachten.
* RS0116324 (ECLI:AT:OGH0002:2002:RS0116324, zu § 1 idF BGBl. I Nr. 142/2000): Zivilinternierung fiel damals nicht unter § 1; die Novelle BGBl. I Nr. 40/2002 hat das geändert. RS0115954 betrifft einen Gesetzesprüfungsantrag zu § 1 Z 1 idF BGBl. I Nr. 142/2000. Beide gelten der früheren Fassung.

Keiner dieser Sätze hat eine Entsprechung als eigene Bedingung im Code: Sie bestimmen, wie die Tatsachenfelder auszufüllen sind.

## Nicht modelliert

* Aus dem übrigen Gesetz: §§ 8 und 9 (Auszahlung), § 10 (Steuer- und Gebührenfreiheit), §§ 13 und 14 (Kostenersatz,
  Verfahren), §§ 16 bis 20 und 22 (Bescheide, Datenverarbeitung, Mitwirkung, Wirkungsbereich, Verweisungen, Vollziehung).
* Der Antrag (§ 15 Abs 1 Satz 1: Leistungen sind durch Antrag geltend zu machen) und der Nachweis der Voraussetzungen durch Unterlagen
  (§ 15 Abs 1 Satz 3), die Mitwirkungspflicht (§ 15 Abs 3, 4).
* Die Beurteilung nach dem Opferfürsorgegesetz (Z 3): Ob die politische Verfolgung im Sinne des OFG vorlag, ist eine Eingabe.
* § 21 und § 21a (Antragsfristen mit früherem Leistungsbeginn): Übergangsrecht, die Fristen sind abgelaufen; der Beginn mit dem
  Antragsmonat (§ 5, siehe `Hoehe`) gilt hier für Anträge danach.
* Die Zuständigkeit des Entscheidungsträgers (§ 11) und die Konkurrenz mehrerer Ansprüche (§ 12).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 KGEG | `ausland_feststehend`, `ausschluss_ja_ausgeschlossen`, `ausschluss_offen_offen`

namespace AustrianLawLean.KGEG.Anspruch

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Tatsachen und Wertungen zum Personenkreis des § 1 KGEG. Alle Felder sind Pflichtangaben ohne Voreinstellung. -/
structure Lebenslauf where
  /-- Österreichische Staatsbürgerschaft (§ 1 Eingangssatz), aufrecht (RS0117915). -/
  oesterreicherin : Bool
  /-- § 1 Z 1: Kriegsgefangenschaft im Verlauf des Ersten oder Zweiten Weltkrieges. -/
  kriegsgefangenschaft : Bool
  /-- § 1 Z 2: im Verlauf des Zweiten Weltkrieges oder während der Besetzung Österreichs von einer ausländischen Macht
  festgenommen und angehalten. RS0119500: »Das Deutsche Reich stellt keine ausländische Macht im Sinn des § 1 Z 2 KGEG dar«. -/
  festgenommenZ2 : Bool
  /-- § 1 Z 2: Diese Festnahme erfolgte aus politischen oder militärischen Gründen (Wertung). -/
  gruende : Wertung
  /-- § 1 Z 3: auf Grund politischer oder drohender politischer Verfolgung im Sinne des Opferfürsorgegesetzes außerhalb der
  Republik (Wertung). -/
  verfolgtImAusland : Wertung
  /-- § 1 Z 3: von einer ausländischen Macht festgenommen und nach Beginn des Zweiten Weltkrieges angehalten. -/
  festgenommenZ3 : Bool
  /-- § 1 Z 3: Diese Festnahme erfolgte ‚aus den in Z 2 angeführten Gründen‘ (Wertung, je Festnahme eigens). -/
  gruendeZ3 : Wertung

/-- § 1 KGEG: Personenkreis. Staatsbürgerschaft und mindestens einer der drei Wege (Z 1, Z 2, Z 3). -/
def personenkreisW (l : Lebenslauf) : Wertung :=
  und (ofBool l.oesterreicherin)
    (oder (ofBool l.kriegsgefangenschaft)
      (oder (und (ofBool l.festgenommenZ2) l.gruende)
        (und l.verfolgtImAusland (und (ofBool l.festgenommenZ3) l.gruendeZ3))))

/-- §§ 1, 2 KGEG: Ist der Anspruch gegeben? ‚nein‘ steht fest, wenn der Personenkreis fehlt; sonst entscheidet auch der
Ausschluss nach § 2 (`ausschluss`), der als Wertung eingegeben wird. -/
def anspruchW (l : Lebenslauf) (ausschluss : Wertung) : Wertung :=
  und (personenkreisW l) (nicht ausschluss)

/-- Ausgang der Leistungsprüfung für eine Person mit `monate` vollen Monaten Gefangenschaft. -/
inductive Ergebnis where
  /-- Monatsbetrag in Cent (§ 4 Abs 1, siehe `Hoehe`). -/
  | betrag (cent : Nat)
  /-- Der Anspruch fehlt: Personenkreis oder § 2 steht fest. -/
  | ausgeschlossen
  /-- Der Personenkreis oder der Ausschluss nach § 2 ist offen. -/
  | offen
  /-- Die Gefangenschaft dauerte weniger als drei Monate: § 4 Abs 1 gewährt dafür keine Leistung (‚sofern‘ mindestens drei
  Monate). -/
  | keineLeistung
  deriving DecidableEq, Repr

/-- Die Leistungsprüfung: Was feststeht (kein Anspruch; weniger als drei Monate, § 4 Abs 1) geht der offenen Wertung vor,
dann die Höhe. -/
def leistungsErgebnis (l : Lebenslauf) (ausschluss : Wertung) (monate : Nat) : Ergebnis :=
  match anspruchW l ausschluss, Hoehe.monatsbetragCent monate with
  | nein, _ => .ausgeschlossen
  | _, none => .keineLeistung
  | offen, some _ => .offen
  | ja, some c => .betrag c

/-- Beispiel: Ein Kriegsgefangener mit österreichischer Staatsbürgerschaft, ohne Ausschluss. -/
def beispielKriegsgefangener : Lebenslauf :=
  { oesterreicherin := true, kriegsgefangenschaft := true, festgenommenZ2 := false, gruende := nein,
    verfolgtImAusland := nein, festgenommenZ3 := false, gruendeZ3 := nein }

/-- **Satz (Staatsbürgerschaft feststehend, Ausschluss offen):** Ohne österreichische Staatsbürgerschaft ist der Anspruch
ausgeschlossen, auch wenn der Ausschluss nach § 2 offen ist. -/
theorem ausland_feststehend (l : Lebenslauf) (h : l.oesterreicherin = false) (m : Nat) :
    leistungsErgebnis l offen m = .ausgeschlossen := by
  simp [leistungsErgebnis, anspruchW, personenkreisW, h, und, ofBool]

/-- **Satz (Ausschluss ‚ja‘):** Steht der Ausschluss nach § 2 fest, ist der Anspruch ausgeschlossen, gleich ob der Personenkreis erfüllt ist. -/
theorem ausschluss_ja_ausgeschlossen (l : Lebenslauf) (m : Nat) :
    leistungsErgebnis l ja m = .ausgeschlossen := by
  unfold leistungsErgebnis anspruchW
  cases personenkreisW l <;> cases Hoehe.monatsbetragCent m <;> rfl

/-- **Satz (Ausschluss ‚offen‘ bleibt offen):** Ist der Personenkreis erfüllt, der Ausschluss offen und die Gefangenschaft
mindestens drei Monate lang, bleibt das Ergebnis offen, nie ‚Betrag‘. -/
theorem ausschluss_offen_offen (l : Lebenslauf) (h : personenkreisW l = ja) (m : Nat) (hm : 3 ≤ m) :
    leistungsErgebnis l offen m = .offen := by
  have hb : ∃ c, Hoehe.monatsbetragCent m = some c := by
    unfold Hoehe.monatsbetragCent
    repeat' split
    all_goals exact ⟨_, rfl⟩
  obtain ⟨c, hc⟩ := hb
  simp [leistungsErgebnis, anspruchW, h, und, nicht, hc]

/-- **Satz (ein Weg genügt, ausgewiesen):** Staatsbürgerschaft und Z 2 allein genügen, gleich was zu Z 1 und Z 3 eingegeben ist. -/
theorem ein_grund_genuegt (l : Lebenslauf) (h1 : l.oesterreicherin = true) (h2 : l.festgenommenZ2 = true)
    (h3 : l.gruende = ja) : personenkreisW l = ja := by
  unfold personenkreisW
  rw [h1, h2, h3]
  cases l.kriegsgefangenschaft <;> cases l.verfolgtImAusland <;> cases l.festgenommenZ3 <;> rfl

/-- **Beispiel (offene Gründe):** Festnahme ohne Kriegsgefangenschaft, politische Gründe ungeklärt: offen. -/
example : leistungsErgebnis { beispielKriegsgefangener with kriegsgefangenschaft := false, festgenommenZ2 := true, gruende := offen } nein 24 = .offen := by
  decide

/-- **Beispiel (Z 3):** Verfolgt im Ausland und aus denselben Gründen angehalten; ohne die Gründe kein Personenkreis. -/
example : personenkreisW { beispielKriegsgefangener with kriegsgefangenschaft := false, verfolgtImAusland := ja, festgenommenZ3 := true, gruendeZ3 := ja } = ja ∧
    personenkreisW { beispielKriegsgefangener with kriegsgefangenschaft := false, verfolgtImAusland := ja, festgenommenZ3 := true, gruendeZ3 := nein } = nein := by
  decide

/-- **Beispiel (Ergebnis mit Betrag):** Kriegsgefangener, 24 Monate, Ausschluss ‚nein‘: 26,00 Euro im Monat. -/
example : leistungsErgebnis beispielKriegsgefangener nein 24 = .betrag 2600 := by
  decide

/-- **Beispiel (offen):** Derselbe Kriegsgefangene, Ausschluss offen: keine Höhe. -/
example : leistungsErgebnis beispielKriegsgefangener offen 24 = .offen := by
  decide

/-- **Beispiel (kurze Gefangenschaft):** Zwei Monate: keine Leistung, auch wenn der Ausschluss offen ist. -/
example : leistungsErgebnis beispielKriegsgefangener nein 2 = .keineLeistung ∧
    leistungsErgebnis beispielKriegsgefangener offen 2 = .keineLeistung := by
  decide

/-- **Beispiel (ausgeschlossen durch § 2):** Ausschluss ‚ja‘. -/
example : leistungsErgebnis beispielKriegsgefangener ja 24 = .ausgeschlossen := by
  decide

/-! ## Die allgemeinen Sätze an Fällen -/

example : leistungsErgebnis { beispielKriegsgefangener with oesterreicherin := false } offen 24 = .ausgeschlossen :=
  ausland_feststehend _ rfl _
example : leistungsErgebnis beispielKriegsgefangener ja 72 = .ausgeschlossen := ausschluss_ja_ausgeschlossen _ _
example : leistungsErgebnis beispielKriegsgefangener offen 72 = .offen := ausschluss_offen_offen _ (by decide) _ (by decide)
example : personenkreisW { beispielKriegsgefangener with festgenommenZ2 := true, gruende := ja } = ja :=
  ein_grund_genuegt _ rfl rfl rfl

end AustrianLawLean.KGEG.Anspruch
