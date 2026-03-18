package attempt3;

import java.util.Objects;

public class PointInfo {
    private double c;
    private double ci;
    private double x;
    private double y;

    public PointInfo(double c, double ci, double x, double y) {
        this.setC(c);
        this.setCi(ci);
        this.setX(x);
        this.setY(y);
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        PointInfo pointInfo = (PointInfo) o;
        return Double.compare(pointInfo.c, c) == 0 &&
                Double.compare(pointInfo.ci, ci) == 0 &&
                Double.compare(pointInfo.x, x) == 0 &&
                Double.compare(pointInfo.y, y) == 0;
    }

    @Override
    public int hashCode() {
        return Objects.hash(c, ci, x, y);
    }

    public double getC() {
        return c;
    }

    public void setC(double c) {
        this.c = c;
    }

    public double getCi() {
        return ci;
    }

    public void setCi(double ci) {
        this.ci = ci;
    }

    public double getX() {
        return x;
    }

    public void setX(double x) {
        this.x = x;
    }

    public double getY() {
        return y;
    }

    public void setY(double y) {
        this.y = y;
    }
}
