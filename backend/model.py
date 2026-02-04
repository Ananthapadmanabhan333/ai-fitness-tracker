class DailyMetrics:
    def __init__(self, steps, calories, avg_hr, workout_minutes):
        self.steps = steps
        self.calories = calories
        self.avg_hr = avg_hr
        self.workout_minutes = workout_minutes

    def activity_score(self):
        return min(100, int((self.steps / 10000) * 100))

    def calorie_score(self):
        return min(100, int((self.calories / 600) * 100))

    def heart_score(self):
        if self.avg_hr < 110:
            return 90
        elif self.avg_hr < 130:
            return 75
        else:
            return 60

    def readiness_score(self):
        return int(
            0.4 * self.activity_score()
            + 0.3 * self.calorie_score()
            + 0.3 * self.heart_score()
        )
