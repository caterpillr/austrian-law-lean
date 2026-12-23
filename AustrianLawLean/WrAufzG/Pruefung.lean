import AustrianLawLean.Grundlagen.Pruefabstand

/-!
# Wiener Aufzugsgesetz 2006: regelmäßige Überprüfung, Prüfintervalle und Toleranz (§ 11 Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Wiener Landesrecht, Fassung vom 23. Dezember 2026 (Gesetzesnummer 20000022, „Wiener Aufzugsgesetz 2006“,
StF LGBl. Nr. 68/2006; Änderungen u. a. LGBl. 34/2009, 35/2013, 17/2016, 71/2018, 28/2023). § 11 (`LWI40016315`), Fassung gültig ab
14. November 2023 (LGBl. Nr. 28/2023), sowie § 2 (`LWI40016308`) und § 13 (`LWI40016317`), CC BY 4.0.

Zitat (wörtlich, vollständige Aufzählung):
* **§ 11 Abs 2** (Wiener Aufzugsgesetz 2006): „Personenaufzüge, deren Fahrkörbe nur an einem Tragmittel hängen, sind in
  Abständen von 6 Monaten, sonstige Aufzüge zur Personenbeförderung sowie Fahrtreppen und Fahrsteige in Abständen von 12
  Monaten, Güteraufzüge, ausgenommen Kleingüteraufzüge, Hubtische zur ausschließlichen Güterbeförderung sowie Aufzüge innerhalb
  einer Nutzungseinheit, in Abständen von 24 Monaten und Kleingüteraufzüge in Abständen von 36 Monaten zu überprüfen. Die genannten
  Fristen dürfen um maximal 3 Monate überschritten werden. Der Stichtag für die nächst fällige regelmäßige Überprüfung bleibt
  dadurch unberührt.“

## Annahmen und Lesarten

1. **Lesart Stichtag.** Für bestehende Aufzüge bestimmt § 21 Abs 6 den Stichtag nach dem Datum der letzten durchgeführten
   Überprüfung; für neue Anlagen sagt das Gesetz nicht ausdrücklich, woraus er sich ergibt. Das Modell nimmt ihn als Eingabe. Alle weiteren Stichtage werden vom ersten aus
   gerechnet (Lesart, damit eine Klemmung am Monatsende nicht weiterwirkt).
2. **Lesart Toleranz.** Die Frist darf um höchstens 3 Monate überschritten werden: eine Überprüfung ist rechtzeitig, wenn sie
   am Stichtag oder spätestens an dem Tag, der drei Monate danach kalendarisch entspricht (`Datum.plusMonate`, Klemmregel:
   31. August + 3 Monate = 30. November), stattfindet. Ob das Ende auf einen freien Tag rückt, ordnet der Text nicht an: offen. Art 5 EuFrÜb und VwGH 96/08/0261, 95/18/0786 legen
   eine Verlängerung nahe, betreffen aber andere Fristen (**Analogie**, siehe `Grundlagen/Pruefabstand`); darauf stützt das
   Modell keine Antwort.
3. **Lesart Nutzungseinheit.** Die Aufzählung nennt „Aufzüge innerhalb einer Nutzungseinheit“ in der 24-Monats-Gruppe, ohne
   Ausnahme für Personen- oder Kleingüteraufzüge. Ein solcher Aufzug innerhalb einer Nutzungseinheit fällt zugleich unter zwei
   Gruppen (6, 12 oder 36 Monate und 24 Monate): das Modell lässt das offen (`none`). Für Güteraufzüge und Hubtische sind es
   in beiden Gruppen 24 Monate.
4. **Einordnung der Anlage.** Welche Gruppe zutrifft, ist eine Tatfrage (Bauart, Tragmittel, Nutzmasse, Nutzungseinheit). Das
   Modell nimmt die Gruppe als Eingabe und prüft nicht, ob die Anlage ein Kleingüteraufzug ist (Begriff und Maße in § 2 Abs 1; die Einordnung bleibt Eingabe).
   **Hubtische mit Bedienpersonen.** § 2 Abs 1 Z 6 zählt Hubtische (Plattform „für die Beförderung von Gütern bzw. von
   Bedienpersonen“) zu den Aufzügen; § 11 Abs 2 nennt Hubtische nur „zur ausschließlichen Güterbeförderung“. Ob Hubtische mit
   Bedienpersonen unter die ‚sonstigen Aufzüge zur Personenbeförderung‘ fallen, sagt das Gesetz nicht ausdrücklich; das Modell
   lässt Abstand und Rechtzeitigkeit offen.
5. **Anwendungsbereich.** Die Anlage fällt unter § 1 Abs 1 (kraftschlüssige Verbindung mit dem Bauwerk; keine bundes- oder
   andere landesgesetzliche Regelung). Das ist vorausgesetzt.
6. **Außerbetriebnahme.** § 13 Abs 4 kennt „eine über den Stichtag für die nächst fällige regelmäßige Überprüfung im Sinne des
   § 11 hinausgehende Außerbetriebnahme eines Aufzuges“: Sie ist zu melden, und vor der Wiederinbetriebnahme hat eine
   regelmäßige Überprüfung zu erfolgen. Ob die Überprüfung dann verspätet ist, sagt der Text nicht; das Ergebnis nach dem Ende
   der Toleranz bleibt für diesen Fall offen (Eingabe `ausserBetrieb`).

## Geltungsbeginn

§ 11 gilt in der gelesenen Fassung ab 14. November 2023 (LGBl. Nr. 28/2023); die Fassung davor (1. Jänner 2014 bis
13. November 2023) ist nicht gelesen. Für einen Stichtag vor dem 14. November 2023 gibt das Modell daher kein Urteil.
Das Stammgesetz tritt drei Monate nach seiner Kundmachung in Kraft (§ 23). Die Übergangsbestimmungen zur Novelle
LGBl. Nr. 28/2023 (§ 26) nennen anhängige Verfahren und Anforderungen an Treppenschrägaufzüge und bestimmte
Personenaufzüge, nicht § 11. § 21 Abs 6 bestimmt für bestehende Aufzüge den Stichtag nach der letzten Überprüfung.

## Rechtsprechung

Abfrage im RIS (Lvwg, Vwgh, Justiz, Stichwort „Aufzugsgesetz“, Rechtssatz und Text): Treffer betreffen andere Fragen
(Anliegerbeitrag, Bauordnung, Aufzug in Oberösterreich). Zu § 11 Abs 2 Wiener Aufzugsgesetz 2006 wurde keine Entscheidung
gefunden. Das ist eine Aussage über die Suche, nicht über die Rechtslage: Die Treffer sind nicht auf Anwendung von § 11 Abs 2
geprüft.

## Befunde

* `rechtzeitig`: „ja“ bis drei Monate nach dem Stichtag; fällt das auf einen freien Tag, sind die Tage bis zum nächsten
  Werktag „offen“.
* `naechsterStichtag`: `naechsterStichtag` nimmt den Prüfungstag nicht als Eingabe (wörtlich
  „bleibt dadurch unberührt“). Gerechnet wird vom ersten Stichtag aus, damit eine Kürzung am Monatsende nicht weiterwirkt
  (Lesart).

## Nicht modelliert

* § 11 Abs 1 und 3 bis 6 (Gutachten, Aufzugsbuch, Mängelfrist, Wärter, außerordentliche Überprüfung).
* § 13 (Sperre; Meldung und Überprüfung bei der Wiederinbetriebnahme nach Abs 4), außer wie in Annahme 6. Insbesondere: Nach
  einer Außerbetriebnahme über den Stichtag verlangt § 13 Abs 4 eine Überprüfung vor der Wiederinbetriebnahme („Vor der
  Wiederinbetriebnahme hat gleichzeitig eine regelmäßige Überprüfung“). Einen Tag der Wiederinbetriebnahme kennt das Modell
  nicht: `rechtzeitig` bleibt auch danach offen, und `naechsterStichtag` berücksichtigt die Außerbetriebnahme nicht.
* § 12 Abs 8b (Erstreckung der Betriebskontrollen auf viermal jährlich für Anlagen mit Fernüberwachung unter den Voraussetzungen der Ziffern 1 bis 5; betrifft die Betriebskontrolle, nicht die regelmäßige Überprüfung nach § 11): die Voraussetzungen sind Tatfragen, nicht gerechnet.
* Aufzugsprüfer, Berufsanerkennung (§§ 16a bis 16q), Betreuungsunternehmen, Sicherheitsprüfung und Maßnahmenfristen (§ 22).
* Übergangsbestimmungen (§§ 21 und 26) außer § 21 Abs 6 und die Sicherheitsprüfung bestehender Aufzüge (§ 22).
* Verwaltungsstrafen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 11 Abs 2 Wiener Aufzugsgesetz 2006 (Intervalle, Toleranz, Stichtag) | `rechtzeitig`, `nie_nein_in_der_toleranz`, `ausser_betrieb_nie_nein`

namespace AustrianLawLean.WrAufzG.Pruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Pruefabstand

/-- Anlagengruppen des § 11 Abs 2 (Wortlaut-Aufzählung). -/
inductive Anlage where
  /-- Personenaufzug, dessen Fahrkorb nur an einem Tragmittel hängt. -/
  | personenMitEinemTragmittel
  /-- sonstige Aufzüge zur Personenbeförderung, Fahrtreppen und Fahrsteige. -/
  | personenSonstigOderFahrtreppe
  /-- Güteraufzüge ohne Kleingüteraufzüge, Hubtische zur ausschließlichen Güterbeförderung. -/
  | gueterUndHubtisch
  /-- Kleingüteraufzüge. -/
  | kleinGueter
  /-- Hubtische mit Bedienpersonen (§ 2 Abs 1 Z 6): in keiner Gruppe des § 11 Abs 2 ausdrücklich genannt. -/
  | hubtischMitBedienpersonen
  deriving DecidableEq, Repr

/-- Beginn der gelesenen Fassung des § 11 (LGBl. Nr. 28/2023). -/
def fassungAb : Datum := ⟨2023, 11, 14⟩

/-- Prüfintervall in Monaten nach § 11 Abs 2 bei einem Stichtag ab `fassungAb`. `none`: Stichtag vor der gelesenen Fassung,
    ein Hubtisch mit Bedienpersonen (Lesart 4), oder die Anlage liegt innerhalb einer Nutzungseinheit und fällt damit unter
    zwei Gruppen mit verschiedenen Abständen (Lesart 3). -/
def intervall (stichtag : Datum) (anlage : Anlage) (inNutzungseinheit : Bool) : Option Nat :=
  if stichtag.lt fassungAb then none
  else match anlage, inNutzungseinheit with
    | .gueterUndHubtisch, _ => some 24
    | .hubtischMitBedienpersonen, _ => none
    | .personenMitEinemTragmittel, false => some 6
    | .personenSonstigOderFahrtreppe, false => some 12
    | .kleinGueter, false => some 36
    | _, true => none

/-- Ist eine Überprüfung am Tag `tag` bei diesem Stichtag noch rechtzeitig (Lesart 2)? `offen` vor der gelesenen Fassung, für
    Hubtische mit Bedienpersonen und zwischen dem rechnerischen und dem auf den nächsten Werktag verschobenen Ende. War der Aufzug
    über den Stichtag hinaus außer Betrieb (`ausserBetrieb`, § 13 Abs 4), ist das Ergebnis nach dem Ende `offen` statt „nein“
    (Lesart 6). -/
def rechtzeitig (anlage : Anlage) (ausserBetrieb : Bool) (stichtag tag : Datum) : Wertung :=
  if stichtag.lt fassungAb || anlage == .hubtischMitBedienpersonen then .offen
  else match rechtzeitigZumStichtag stichtag tag, ausserBetrieb with
    | .nein, true => .offen
    | w, _ => w

/-! ## Sätze und Beispiele -/

/-- Bis zum rechnerischen Ende der Toleranz sagt das Modell nie „nein“, für jede Anlage, jeden Stichtag und jeden Tag. -/
theorem nie_nein_in_der_toleranz (a : Anlage) (b : Bool) (s t : Datum) (h : t.toTag ≤ (s.plusMonate toleranzMonate).toTag) :
    rechtzeitig a b s t ≠ .nein := by
  have hr := nie_nein_bis_zum_rechnerischen_ende s t h
  unfold rechtzeitig
  split
  · simp
  · split
    · simp
    · exact hr

/-- § 13 Abs 4: War der Aufzug über den Stichtag hinaus außer Betrieb, sagt das Modell nie „nein“. -/
theorem ausser_betrieb_nie_nein (a : Anlage) (s t : Datum) : rechtzeitig a true s t ≠ .nein := by
  unfold rechtzeitig
  split
  · simp
  · split
    · simp
    · rename_i h
      intro hn
      exact h hn rfl

/-- Hubtische mit Bedienpersonen: weder Abstand noch Urteil über die Rechtzeitigkeit. -/
example : intervall ⟨2026, 1, 15⟩ .hubtischMitBedienpersonen false = none := by decide
example : rechtzeitig .hubtischMitBedienpersonen false ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ = .offen := by decide +kernel

/-- Derselbe Tag nach dem Ende der Toleranz: im Betrieb zu spät, außer Betrieb offen; vor dem Ende in beiden Fällen rechtzeitig. -/
example : rechtzeitig .personenSonstigOderFahrtreppe true ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = .offen := by decide +kernel
example : rechtzeitig .personenSonstigOderFahrtreppe true ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = .ja := by decide +kernel

example : rechtzeitig .personenSonstigOderFahrtreppe false ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ ≠ .nein :=
  nie_nein_in_der_toleranz .personenSonstigOderFahrtreppe false ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ (by decide +kernel)

/-- Grenze an einem Werktag: Stichtag 15. Jänner 2026, der 15. April 2026 (Mittwoch) ist rechtzeitig, der 16. April nicht. -/
example : rechtzeitig .personenSonstigOderFahrtreppe false ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = .ja := by decide +kernel
example : rechtzeitig .personenSonstigOderFahrtreppe false ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = .nein := by decide +kernel

/-- Ende am Sonntag (Stichtag 1. August 2026, Ende 1. November 2026, Allerheiligen): der Montag danach ist offen, der Dienstag
    zu spät. -/
example : rechtzeitig .personenSonstigOderFahrtreppe false ⟨2026, 8, 1⟩ ⟨2026, 11, 2⟩ = .offen := by decide +kernel
example : rechtzeitig .personenSonstigOderFahrtreppe false ⟨2026, 8, 1⟩ ⟨2026, 11, 3⟩ = .nein := by decide +kernel

/-- Vor der gelesenen Fassung kein Urteil. -/
example : rechtzeitig .personenSonstigOderFahrtreppe false ⟨2023, 11, 13⟩ ⟨2023, 11, 13⟩ = .offen := by decide +kernel
example : intervall ⟨2023, 11, 13⟩ .kleinGueter false = none := by decide
example : intervall fassungAb .kleinGueter false = some 36 := by decide

/-- Die Gruppen der Aufzählung. -/
example : intervall ⟨2026, 1, 15⟩ .personenMitEinemTragmittel false = some 6 := by decide
example : intervall ⟨2026, 1, 15⟩ .personenSonstigOderFahrtreppe false = some 12 := by decide
example : intervall ⟨2026, 1, 15⟩ .gueterUndHubtisch true = some 24 := by decide
example : intervall ⟨2026, 1, 15⟩ .kleinGueter true = none := by decide

/-- Stichtag 31. August 2026, halbjährlich: der zweite Folgestichtag ist wieder ein 31. August. -/
example : naechsterStichtag ⟨2026, 8, 31⟩ 6 1 = ⟨2027, 2, 28⟩ := by decide
example : naechsterStichtag ⟨2026, 8, 31⟩ 6 2 = ⟨2027, 8, 31⟩ := by decide

/-- Monatsende: 31. August + 3 Monate = 30. November 2026 (Montag). -/
example : rechtzeitig .personenSonstigOderFahrtreppe false ⟨2026, 8, 31⟩ ⟨2026, 11, 30⟩ = .ja := by decide +kernel
example : rechtzeitig .personenSonstigOderFahrtreppe false ⟨2026, 8, 31⟩ ⟨2026, 12, 1⟩ = .nein := by decide +kernel

/-- Feiertag an einem Werktag: Ende am 14. Mai 2026 (Christi Himmelfahrt), der 15. Mai ist offen. -/
example : rechtzeitig .personenSonstigOderFahrtreppe false ⟨2026, 2, 14⟩ ⟨2026, 5, 15⟩ = .offen := by decide +kernel


/-! ### Grenztage: Monatsende, 29. Februar, 24. Dezember -/

/-- Vom 29. Februar 2028: nach einem Jahr der 28. Februar 2029, nach vier Jahren wieder ein 29. Februar. -/
example : naechsterStichtag ⟨2028, 2, 29⟩ 12 1 = ⟨2029, 2, 28⟩ := by decide
example : naechsterStichtag ⟨2028, 2, 29⟩ 12 4 = ⟨2032, 2, 29⟩ := by decide

/-- Ende am 24. Dezember 2026 (Donnerstag): an dem Tag rechtzeitig; bis zum Montag, 28. Dezember, offen; danach zu spät. -/
example : rechtzeitig .personenSonstigOderFahrtreppe false ⟨2026, 9, 24⟩ ⟨2026, 12, 24⟩ = .ja := by decide +kernel
example : rechtzeitig .personenSonstigOderFahrtreppe false ⟨2026, 9, 24⟩ ⟨2026, 12, 28⟩ = .offen := by decide +kernel
example : rechtzeitig .personenSonstigOderFahrtreppe false ⟨2026, 9, 24⟩ ⟨2026, 12, 29⟩ = .nein := by decide +kernel

/-- Erster Tag, als festes Datum: 14. November 2023. -/
example : intervall ⟨2023, 11, 14⟩ .kleinGueter false = some 36 := by decide

end AustrianLawLean.WrAufzG.Pruefung
