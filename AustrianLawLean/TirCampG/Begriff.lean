import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Campinggesetz 2001 (TirCampG): „Mobilheim“, „wechselnde Gäste“ und die Unterbrechung (§ 2 lit f, lit g; § 2 lit f Halbsatz 2)

Fassung: RIS, Landesrecht Tirol, Fassung vom 23. Dezember 2026, CC BY 4.0. Campinggesetz 2001, Tiroler (Gesetzesnummer `20000099`, LGBl. Nr. 37/2001, zuletzt geändert durch LGBl. Nr. 76/2024). Dokumentnummer des § 2 (Fassung heute, gültig seit 16. 11. 2024): `LTI40051519`.

Zitate (wörtlich, Fassung vom 23. Dezember 2026):
* **§ 2 lit f TirCampG:** „wechselnde Gäste“ Personen, die nicht länger als sechs Wochen auf einem Campingplatz kampieren, wobei Unterbrechungen des Aufenthaltes bis zu zwei Wochen unberücksichtigt bleiben;
* **§ 2 lit g TirCampG:** „Mobilheime“ freistehende im Ganzen oder in Teilen transportable Wohnobjekte samt Einrichtungen im Sinn des § 6 Abs. 1 lit. c Z 2 und 3 (Vorzelte, Vordächer, Balkone, Terrassen udgl.), die der Unterbringung ständig wechselnder Gäste im Rahmen des Tourismus dienen und die aufgrund ihrer Bauweise geeignet sind, an wechselnden Orten für einen begrenzten Zeitraum errichtet zu werden;

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 im RIS (VwGH, Suchwort ‚Campingplatz‘, nur Rechtssätze; Trefferliste 57, davon gelesen: Ro 2022/06/0014 und Ro 2016/06/0008, beide Tirol). Zu § 2 lit g ist die erste einschlägig; die zweite betrifft die Begriffe nicht:

* **VwGH Ro 2022/06/0014, 20. Juni 2023** (ECLI:AT:VWGH:2023:RO2022060014.J02), Rechtssatz zu den Begriffen „Mobilheim“ und „transportabel“ (Rz 17): »Von einem transportablen Wohnobjekt kann jedenfalls dann gesprochen werden, wenn dieses Objekt ohne Schädigung der Substanz vom Aufstellungsort entfernt, an einen anderen Ort verbracht und dort wieder errichtet werden kann.« Das aus den Erläuterungen zur Novelle LGBl. Nr. 48/2021 abgeleitete Erfordernis eigener Räder hat der VwGH abgelehnt (Rz 20 und 23). Das Modell übernimmt den Satz nicht als Definition, sondern nennt ihn als Auslegung des Wortlauts von lit g; er geht in die Eingabe `transportabel` ein.
* **VwGH Ro 2016/06/0008, 24. Oktober 2017:** betrifft nicht die Begriffe, sondern die Anzeige nach § 4 Abs 1 und die Zuständigkeit der Bezirksverwaltungsbehörde gegenüber der Tiroler Bauordnung 2011. Hier nicht modelliert.
* **VwGH Ra 2025/06/0226, 18. November 2025** (ECLI:AT:VWGH:2025:RA2025060226.L01), Rechtssatz zu „Campingplätze“ (lit b): »Dem klaren Wortlaut des § 2 lit. b Tiroler Campinggesetz 2001 zufolge sind "Campingplätze" Grundstücke oder Teile davon, die zum Kampieren (vgl. § 2 lit. a leg. cit.) bereitgestellt werden.« Der Satz führt weiter aus, die Begriffsdefinition enthalte keinen Hinweis auf eine Ausweisung als Sonderfläche im Flächenwidmungsplan; diese sei eine Voraussetzung dafür, dass ein Vorhaben nicht nach § 4 Abs 4 lit c untersagt wird. Lit b ist hier nicht als Funktion gerechnet.

Die Suche „Mobilheim“ im VwGH-Rechtssatzbestand (Abfrage vom 23. 12. 2026, 113 Treffer; gespeichert und durchgesehen nur die erste Trefferseite) hat darüber hinaus Ra 2025/06/0226 und zwei Entscheidungen der Jahre 2008 und 2007 als Treffer; nur Ra 2025/06/0226 ist gelesen. Zu „wechselnde Gäste“ (lit f) und zur Unterbrechung keine Entscheidung gefunden (Gegenlesart offen, siehe Annahmen): VwGH-Rechtssätze zum Suchwort ‚Campingplatz‘; LVwG, Suchworte ‚wechselnde Gäste‘ und Campingplatz (die Tiroler Treffer geben den Begriff nur wieder), Stand 23. Dezember 2026.

* **LVwG Tirol LVwG-2025/15/3075-1, 22. Dezember 2025:** Ein Grundstück ist erst zum Kampieren „bereitgestellt“, wenn ein Mindestmaß an Einrichtungen vorhanden ist; ein gebührenpflichtiger Parkplatz mit Nächtigung ist kein Campingplatz (ordentliche Revision zugelassen). Lit b ist hier nicht als Funktion gerechnet.

## Befunde

* **Die Grenze für „wechselnde Gäste“ liegt bei 42 Tagen (`wechselnd_grenze`):** Wer bis zu sechs Wochen kampiert, ist ein wechselnder Gast; 43 Tage nicht mehr. Ob kurze Unterbrechungen von den Tagen abzuziehen sind, ist offen (nächster Punkt).
* **Was eine Unterbrechung bedeutet, ist offen (`lesarten_unterbrechung`):** Unterbrechungen bis zu 14 Tagen „unberücksichtigt bleiben“. Werden sie abgezogen, ist ein Gast mit 50 Tagen und 14 Tagen Pause wechselnd; läuft der Aufenthalt durch, ist er es nicht. Was eine längere Unterbrechung bewirkt (etwa einen neuen Aufenthalt), sagt der Text nicht.
* **Weniger Tage bleiben wechselnd (`wechselnd_monoton`):** Wer weniger Tage als ein wechselnder Gast kampiert, ist auch wechselnd.

**Annahmen (Lesarten):** (1) `unterbrechungUnberuecksichtigt` sagt nur, ob eine einzelne Unterbrechung höchstens 14 Tage dauert. (2) „nicht länger als sechs Wochen“ wird als 6 × 7 = 42 Tage gerechnet; ob ein Teil eines Tages zählt, ist nicht entschieden. (3) Das Modell kennt den Begriff nur über Tage, nicht über Nächte. (4) Wie die Tage mit Unterbrechung zu zählen sind, ist offen; `wechselnderGast` nimmt die gezählten Tage als Eingabe.

Sätze, die nur die Definition an ihren Grenzen entfalten (`*_grenze`, `*_monoton`), sind ausgewiesen: Sie sagen nichts über den Wortlaut hinaus.

## Geltungsbeginn

Das Gesetz ist am 1. Juni 2001 in Kraft getreten (§ 18 Abs 1). Lit f (wechselnde Gäste, Unterbrechung) lautet seither gleich; lit g (Mobilheime) gibt es erst seit 26. März 2021 (LGBl. Nr. 48/2021), davor gibt `mobilheim` `none`. Der Stichtag ist der Tag, an dem das Objekt beurteilt wird. Das Übergangsrecht des § 17 steht in `Bewilligung.lean`.

## Nicht modelliert

Die Begriffe „Campingplätze“ (lit b, siehe VwGH Ra 2025/06/0226), „Standplätze“ (lit c), „Kurzzeitstandplätze“ (lit d), „wesentliche Änderung“ (lit e) und „Wohnmobile“ (lit h) sowie „Kampieren“ (lit a) sind in diesem Modul nicht als Definition gerechnet. Das Gesetz kennt keine Mindestgröße und keine Mindestgästezahl für Campingplätze (lit b, § 1 Abs 1), anders als Kärnten und Vorarlberg. Die Ausnahmen des § 1 Abs 2 (Kampieren aus kurzem Anlass, Biwakieren) und der Verordnungsweg nach § 3 Abs 6 sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 lit f und lit g TirCampG, VwGH Ro 2022/06/0014 | `wechselnd_grenze`, `wechsel_unterbrechung_grenze`, `wechselnd_monoton`, `lesarten_unterbrechung`

namespace AustrianLawLean.TirCampG.Begriff

/-! ## Wechselnde Gäste (§ 2 lit f) -/

/-- § 2 lit f, Satz 1: ein wechselnder Gast kampiert nicht länger als sechs Wochen, also höchstens 42 Tage. Eingabe: die gezählten Tage (ob Unterbrechungen abzuziehen sind, ist offen, siehe Annahmen). -/
def wechselnderGast (gezaehlteTage : Nat) : Bool :=
  decide (gezaehlteTage ≤ 42)

/-- § 2 lit f: eine Unterbrechung des Aufenthalts von höchstens zwei Wochen (14 Tage) bleibt unberücksichtigt. Über längere sagt der Text nichts. -/
def unterbrechungUnberuecksichtigt (tage : Nat) : Bool :=
  decide (tage ≤ 14)

theorem wechselnd_grenze :
    wechselnderGast 42 = true ∧ wechselnderGast 43 = false := by
  decide

theorem wechsel_unterbrechung_grenze :
    unterbrechungUnberuecksichtigt 14 = true ∧ unterbrechungUnberuecksichtigt 15 = false := by
  decide

theorem wechselnd_monoton (a b : Nat) (h : a ≤ b) (hb : wechselnderGast b = true) :
    wechselnderGast a = true := by
  unfold wechselnderGast at *
  simp at *
  omega

/-- Die zwei Lesarten gehen auseinander: 50 Tage Aufenthalt mit 14 Tagen Unterbrechung. Abgezogen sind es 36 Tage (wechselnd), durchlaufend 50 Tage (nicht wechselnd). -/
theorem lesarten_unterbrechung :
    unterbrechungUnberuecksichtigt 14 = true ∧ wechselnderGast (50 - 14) = true ∧ wechselnderGast 50 = false := by
  decide

/-- Ein Gast mit 43 gezählten Tagen ist nicht mehr wechselnd (`wechselnd_grenze`). -/
example : wechselnderGast 43 = false := wechselnd_grenze.2

/-! ## Mobilheim (§ 2 lit g) -/

/-- § 2 lit g (seit 26. März 2021, LGBl. Nr. 48/2021): ein Mobilheim ist ein freistehendes, im Ganzen oder in Teilen transportables Wohnobjekt, das der Unterbringung ständig wechselnder Gäste im Rahmen des Tourismus dient und aufgrund seiner Bauweise an wechselnden Orten für einen begrenzten Zeitraum errichtet werden kann. Die Eingaben sind diese fünf Tatsachen; die Auslegung von ‚transportabel‘ (VwGH Ro 2022/06/0014) geht in die Eingabe ein. Vor dem 26. März 2021 gibt es den Begriff nicht (`none`). -/
def mobilheim (stichtag : AustrianLawLean.Grundlagen.Datum)
    (freistehend transportabel wechselndeGaeste imTourismus bauweiseGeeignet : Bool) : Option Bool :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag ⟨2021, 3, 26⟩ then none
  else some (freistehend && transportabel && wechselndeGaeste && imTourismus && bauweiseGeeignet)

/-- Beispiel: Sind alle Merkmale gegeben, ist es ein Mobilheim; fehlt die Transportabilität, nicht; vor der Novelle keine Antwort. -/
theorem beispiel_mobilheim :
    mobilheim ⟨2026, 12, 23⟩ true true true true true = some true ∧
      mobilheim ⟨2026, 12, 23⟩ true false true true true = some false ∧
      mobilheim ⟨2021, 3, 25⟩ true true true true true = none ∧
      mobilheim ⟨2021, 3, 26⟩ true true true true true = some true := by
  decide

end AustrianLawLean.TirCampG.Begriff
